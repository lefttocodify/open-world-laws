import Lean
import OWL.Audit.Export.Values

/-!
# One rule for every type

The cell contract writes any Lean value as JSON, and any type as a shape, by one rule, so that the
export needs no code for any one topic. For a type, `writerOf` generates the function that writes
its values: Lean's own types, Core's `Date`, `Cite` and `Narrowed`, lists, arrays and options call
the functions of `OWL.Audit.Export.Values`; any other inductive type gets a function of its own,
generated from its constructors:

- a structure is an object with one key for each field, in snake_case;
- an inductive type whose constructors have no fields is the constructor's name in kebab-case;
- any other inductive type is an object whose `case` names the constructor in kebab-case, with
  its fields beside it.

Proofs are left out, and so are instances; a function or a type cannot be written, and the export
stops on one. The generated functions are added to the loaded environment, compiled, and run in
Lean's interpreter; they are never written to a file. `shapeOf` follows the same rule to give a
type's shape, with the doc comments of its fields and constructors.
-/

namespace OWL.Audit.Export

open Lean Meta

/-- A name written with a separator before each capital letter, all in lowercase: `perWeek` is
`per_week` with `_`, and `notApplicable` is `not-applicable` with `-`. -/
def separated (separator : Char) (s : String) : String :=
  String.ofList (s.toList.foldl (fun out c =>
    if c.isUpper then (if out.isEmpty then out else out ++ [separator]) ++ [c.toLower]
    else out ++ [c]) [])

/-- The JSON key of a field: its Lean name in snake_case. -/
def keyOf (field : Name) : String :=
  match field.eraseMacroScopes with
  | .str _ s => separated '_' s
  | other => separated '_' (toString other)

/-- How a constructor is written: its Lean name in kebab-case. -/
def caseOf (ctor : Name) : String :=
  match ctor with
  | .str _ s => separated '-' s
  | other => separated '-' (toString other)

/-- What the generator keeps while it writes the functions for a set of types. -/
structure Generated where
  /-- The function generated for each type, by the type. -/
  writers : Std.HashMap Expr Name := {}
  /-- The functions generated and not yet added: name, type and value. -/
  pending : Array (Name × Expr × Expr) := #[]
  /-- How many functions have been generated, which numbers the next one. -/
  count : Nat := 0

/-- The generator's monad. -/
abbrev GenM := StateRefT Generated MetaM

/-- The type of JSON values. -/
def jsonType : Expr :=
  mkConst ``Lean.Json

/-- A string literal as JSON. -/
def jsonString (s : String) : Expr :=
  mkApp (mkConst ``stringJson) (mkStrLit s)

/-- A list of key and value pairs, for `objectJson` and `caseJson`. -/
def pairList (pairs : Array (String × Expr)) : MetaM Expr := do
  let pair := mkApp2 (mkConst ``Prod [Level.zero, Level.zero]) (mkConst ``String) jsonType
  mkListLit pair (← pairs.toList.mapM fun (key, value) =>
    pure (mkApp4 (mkConst ``Prod.mk [Level.zero, Level.zero]) (mkConst ``String) jsonType
      (mkStrLit key) value))

/-- A type with each argument that is itself a type put in weak head normal form, so that one
type gets one function however it is written. -/
partial def normalType (type : Expr) : MetaM Expr := do
  let type ← whnf type
  type.withApp fun f args => do
    let args ← args.mapM fun a => do
      if (← isType a) then normalType a else pure a
    return mkAppN f args

/-- Whether a field is left out of a value: a proof, an instance, or a type. -/
def leftOut (type : Expr) : MetaM Bool := do
  if (← isProp type) then return true
  if (← isClass? type).isSome then return true
  return (← whnf type).isSort

/-- The fields of a constructor that a value keeps, each with its Lean name, after the
parameters, for a body built from them. -/
def keptFields (fields : Array Expr) : MetaM (Array Expr) :=
  fields.filterM fun f => do return !(← leftOut (← inferType f))

/-- Stop with a message that names the type the export cannot write. -/
def cannotWrite {α : Type} (type : Expr) (why : String) : MetaM α := do
  throwError "the export cannot write a value of type {← ppExpr type}: {why}"

mutual

/-- The function, of type `type → Json`, that writes values of a type. -/
partial def writerOf (type : Expr) : GenM Expr := do
  let type ← normalType type
  if type.isForall then cannotWrite type "it is a function"
  if type.isSort then cannotWrite type "it is a type"
  match type.getAppFn, type.getAppArgs with
  | .const ``Bool _, #[] => return mkConst ``boolJson
  | .const ``Nat _, #[] => return mkConst ``natJson
  | .const ``Int _, #[] => return mkConst ``intJson
  | .const ``String _, #[] => return mkConst ``stringJson
  | .const ``Char _, #[] => return mkConst ``charJson
  | .const ``OWL.Date _, #[] => return mkConst ``dateJson
  | .const ``OWL.Cite _, #[] => return mkConst ``citeJson
  | .const ``List _, #[item] => return mkApp2 (mkConst ``listJson) item (← writerOf item)
  | .const ``Array _, #[item] => return mkApp2 (mkConst ``arrayJson) item (← writerOf item)
  | .const ``Option _, #[item] => return mkApp2 (mkConst ``optionJson) item (← writerOf item)
  | .const ``OWL.Narrowed _, #[kind, listed, headline, effective] =>
    return mkAppN (mkConst ``narrowedJson) #[kind, listed, headline, effective,
      ← writerOf kind, ← writerOf (mkApp (mkConst ``OWL.Outcome) headline),
      ← writerOf (mkApp (mkConst ``OWL.Outcome) effective), ← writerOf (mkConst ``OWL.Accounted)]
  | .const name levels, args => inductiveWriter type name levels args
  | _, _ => cannotWrite type "it is not an inductive type"

/-- The function generated for an inductive type, by its constructors. -/
partial def inductiveWriter (type : Expr) (name : Name) (levels : List Level)
    (params : Array Expr) : GenM Expr := do
  if let some writer := (← get).writers[type]? then return mkConst writer
  let env ← getEnv
  let some (.inductInfo info) := env.find? name | cannotWrite type "it is not an inductive type"
  unless info.numIndices == 0 && params.size == info.numParams do
    cannotWrite type "it is an indexed family"
  let writer := (`OWL.Audit.Export.generated).str s!"writer{(← get).count}"
  modify fun s => { s with writers := s.writers.insert type writer, count := s.count + 1 }
  let value ← withLocalDeclD `x type fun x => do
    let body ← if isStructure env name then structureBody name x
      else variantBody info levels params x
    mkLambdaFVars #[x] body
  let writerType ← mkArrow type jsonType
  modify fun s => { s with pending := s.pending.push (writer, writerType, value) }
  return mkConst writer

/-- The body that writes a structure `x`: an object, one key for each field. -/
partial def structureBody (name : Name) (x : Expr) : GenM Expr := do
  let mut pairs := #[]
  for field in getStructureFieldsFlattened (← getEnv) name (includeSubobjectFields := false) do
    let value ← mkProjection x field
    let fieldType ← inferType value
    if (← leftOut fieldType) then continue
    if fieldType.containsFVar x.fvarId! then
      cannotWrite (← inferType x) s!"the type of its field {field} depends on another field"
    pairs := pairs.push (keyOf field, mkApp (← writerOf fieldType) value)
  return mkApp (mkConst ``objectJson) (← pairList pairs)

/-- The body that writes `x` of an inductive type that is not a structure, by cases. -/
partial def variantBody (info : InductiveVal) (levels : List Level) (params : Array Expr)
    (x : Expr) : GenM Expr := do
  let ctorTypes ← info.ctors.toArray.mapM fun ctor => do
    let ctorInfo ← getConstInfoCtor ctor
    instantiateForall (ctorInfo.type.instantiateLevelParams ctorInfo.levelParams levels) params
  let counts ← ctorTypes.mapM fun ctorType =>
    forallTelescope ctorType fun fields _ => return (← keptFields fields).size
  let enumeration := counts.all (· == 0)
  let mut minors := #[]
  for ctor in info.ctors, ctorType in ctorTypes do
    let minor ← forallTelescope ctorType fun fields _ => do
      if enumeration then return ← mkLambdaFVars fields (jsonString (caseOf ctor))
      let mut pairs := #[]
      for field in ← keptFields fields do
        let fieldType ← inferType field
        if fields.any fun f => fieldType.containsFVar f.fvarId! then
          cannotWrite (← inferType x) s!"a field of {ctor} has a type that depends on another"
        pairs := pairs.push (keyOf (← field.fvarId!.getUserName),
          mkApp (← writerOf fieldType) field)
      mkLambdaFVars fields
        (mkApp2 (mkConst ``caseJson) (mkStrLit (caseOf ctor)) (← pairList pairs))
    minors := minors.push minor
  let motive ← mkLambdaFVars #[x] jsonType
  return mkAppN (mkConst (mkCasesOnName info.name) (Level.one :: levels))
    (params ++ #[motive, x] ++ minors)

end

/-- Add the functions generated so far to the environment, and compile them. They are unsafe,
so a type that holds itself, as a tree does, gets a function that calls itself. -/
def addWriters : GenM Unit := do
  let pending := (← get).pending
  if pending.isEmpty then return
  let names := pending.toList.map (·.1)
  let decls := pending.toList.map fun (name, type, value) =>
    { name, levelParams := [], type, value, hints := .opaque, safety := .unsafe, all := names :
      DefinitionVal }
  withOptions (fun o => Compiler.compiler.relaxedMetaCheck.set
      (Compiler.compiler.postponeCompile.set (Elab.async.set o false) false) true) do
    addDecl (.mutualDefnDecl decls)
    compileDecls names.toArray
  modify fun s => { s with pending := #[] }

/-- Run an expression of type `Json` in Lean's interpreter, after adding the functions it may
call. -/
unsafe def evalJsonUnsafe (value : Expr) : GenM Json := do
  addWriters
  evalExpr Json jsonType value (safety := .unsafe)

/-- Run an expression of type `Json` in Lean's interpreter. -/
@[implemented_by evalJsonUnsafe]
opaque evalJson (value : Expr) : GenM Json

/-- Write a value of a type as JSON, by running the function generated for the type. -/
def writeValue (type value : Expr) : GenM Json := do
  evalJson (mkApp (← writerOf type) value)

/-- The doc comment of a declaration, without the space around it, or the empty string. -/
def docOf (name : Name) : MetaM String := do
  return ((← findDocString? (← getEnv) name).getD "").trimAscii.copy

/-- A shape with no keys but its type. -/
def plainShape (type : String) : Json :=
  Json.mkObj [("type", type)]

/-- The shapes Core's own vocabulary has, by the name of the type. -/
def coreShapes : List (Name × String) :=
  [(``OWL.Date, "date"), (``OWL.Money, "money"), (``OWL.Rate, "rate"), (``OWL.Ratio, "ratio"),
    (``OWL.Duration, "duration"), (``OWL.VoteThreshold, "vote-threshold"), (``OWL.Actor, "actor")]

/-- The checklist of a narrowed answer as its values are written, in order. -/
def checklistOf (kind listed : Expr) : GenM (Array String) := do
  let written ← evalJson (mkApp3 (mkConst ``checklistJson) kind listed (← writerOf kind))
  match written with
  | .arr items => return items.filterMap fun | .str s => some s | _ => none
  | _ => return #[]

/-- The shape of a type: what the site needs to show, sort and compare its values. `seen` holds
the types around this one, so that a type that holds itself is refused. -/
partial def shapeOf (type : Expr) (seen : List Expr := []) : GenM Json := do
  let type ← normalType type
  if seen.contains type then
    cannotWrite type "it holds itself, and a shape cannot"
  let inner (t : Expr) := shapeOf t (type :: seen)
  match type.getAppFn, type.getAppArgs with
  | .const ``Bool _, #[] => return plainShape "boolean"
  | .const ``Nat _, #[] | .const ``Int _, #[] => return plainShape "integer"
  | .const ``String _, #[] | .const ``Char _, #[] => return plainShape "string"
  | .const ``OWL.Outcome _, #[item] =>
    return Json.mkObj [("type", "outcome"), ("item", ← inner item)]
  | .const ``Option _, #[item] => return Json.mkObj [("type", "option"), ("item", ← inner item)]
  | .const ``List _, #[item] | .const ``Array _, #[item] =>
    return Json.mkObj [("type", "list"), ("item", ← inner item)]
  | .const ``OWL.Narrowed _, #[kind, listed, headline, effective] =>
    let some (.inductInfo info) := (← getEnv).find? kind.getAppFn.constName
      | cannotWrite kind "a checklist is an inductive type"
    let docs ← info.ctors.mapM fun c => do return (caseOf c, ← docOf c)
    let kinds := (← checklistOf kind listed).map fun (k : String) =>
      Json.mkObj [("value", .str k), ("description", .str ((docs.lookup k).getD ""))]
    return Json.mkObj [("type", "narrowed"), ("kinds", .arr kinds),
      ("headline", ← inner headline), ("effective", ← inner effective)]
  | .const ``OWL.Cite _, #[] =>
    let fields ← [("jurisdiction", `source), ("provision", `provision), ("version", `version),
      ("language", `language), ("quote", `quote)].mapM fun (key, field) => do
        return Json.mkObj [("key", key), ("description", ← docOf (`OWL.Cite ++ field)),
          ("shape", plainShape "string")]
    return Json.mkObj [("type", "structure"), ("fields", .arr fields.toArray)]
  | .const name levels, params =>
    if let some shape := coreShapes.lookup name then return plainShape shape
    let env ← getEnv
    let some (.inductInfo info) := env.find? name | cannotWrite type "it is not an inductive type"
    if isStructure env name then
      return ← withLocalDeclD `x type fun x => do
        let mut fields := #[]
        for field in getStructureFieldsFlattened env name (includeSubobjectFields := false) do
          let fieldType ← inferType (← mkProjection x field)
          if (← leftOut fieldType) then continue
          let owner := (findField? env name field).getD name
          fields := fields.push (Json.mkObj [("key", keyOf field),
            ("description", ← docOf (owner ++ field)), ("shape", ← inner fieldType)])
        return Json.mkObj [("type", "structure"), ("fields", .arr fields)]
    let mut cases := #[]
    let mut enumeration := true
    for ctor in info.ctors do
      let ctorInfo ← getConstInfoCtor ctor
      let ctorType ← instantiateForall
        (ctorInfo.type.instantiateLevelParams ctorInfo.levelParams levels) params
      let fields ← forallTelescope ctorType fun fields _ => do
        (← keptFields fields).mapM fun f => do
          return Json.mkObj [("key", keyOf (← f.fvarId!.getUserName)), ("description", ""),
            ("shape", ← inner (← inferType f))]
      if !fields.isEmpty then enumeration := false
      cases := cases.push (ctor, fields)
    if enumeration then
      return Json.mkObj [("type", "enumeration"), ("values", .arr (← cases.mapM fun (c, _) => do
        return Json.mkObj [("value", caseOf c), ("description", ← docOf c)]))]
    return Json.mkObj [("type", "variant"), ("cases", .arr (← cases.mapM fun (c, fields) => do
      return Json.mkObj [("case", caseOf c), ("description", ← docOf c),
        ("fields", .arr fields)]))]
  | _, _ => cannotWrite type "it is not an inductive type"

end OWL.Audit.Export
