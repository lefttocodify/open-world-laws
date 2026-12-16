import OWL.Topics.Gov.Prosecution.Chief.V1

/-!
# Spain's chief prosecutor: local facts

There is one Fiscal General del Estado, chosen in one way. From 11 October 2007 the Organic
Statute of the Public Prosecution Service answers two holders apart: one who has held the office
for less than two years, for whom article 31.2 lifts the bar on renewing the mandate, and the one
whom the first paragraph of its ninth transitional provision keeps in office from that day. Each is
a fact of its own, false for the standard question.
-/

namespace OWL.World.ES.Cells.GovProsecutionChief

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the holder has held the office for less than two years, «durante un periodo inferior
  a dos años» in the words of article 31.2 of the Organic Statute. While it is true the bar on
  renewing the mandate is lifted, with no number in its place; once the holder has held the office
  two years it is false, and the general limit of one mandate answers. Whether the two years count
  the last mandate or the whole time in office decides when it is true, and is left to a person. -/
  underTwoYears : Bool
  /-- Whether the holder is the one who held the office on 11 October 2007, «Quien desempeñe las
  funciones de Fiscal General del Estado a la entrada en vigor de la presente Ley» in the words of
  the ninth transitional provision, and has held it since. -/
  keptOn : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovProsecutionChief
