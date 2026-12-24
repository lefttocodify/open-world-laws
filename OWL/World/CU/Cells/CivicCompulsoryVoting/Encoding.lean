import OWL.World.CU.Cells.CivicCompulsoryVoting.Local

/-!
# Cuba's compulsory voting: the encoding

Article 205 of the Constitution of 2019 says that the vote is a right of citizens and that Cubans
over sixteen exercise it voluntarily. Article 204 gives citizens the right to take part in periodic
elections, by a free vote. So voting is voluntary from the Constitution's first day. No provision
that the text mirror holds makes voting a duty or sets a penalty for not voting.
-/

namespace OWL.World.CU.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- Constitution, article 205, opening words: the vote is a right, exercised voluntarily. -/
def a205 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "El voto es un derecho de los ciudadanos. Lo ejercen voluntariamente los cubanos, \
      hombres y mujeres, mayores de dieciséis años de edad" }

/-- Constitution, article 204: the right to take part in periodic elections, by a free vote. -/
def a204 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-204", version := "2019-04-10"
    language := "es"
    quote := "Todos los ciudadanos, con capacidad legal para ello, tienen derecho a intervenir en \
      la dirección del Estado, bien directamente o por intermedio de sus representantes elegidos \
      para integrar los órganos del Poder Popular y a participar, con ese propósito, en la forma \
      prevista en la ley, en elecciones periódicas, plebiscitos y referendos populares, que serán \
      de voto libre, igual, directo y secreto." }

/-- The rule since the Constitution of 2019: the vote is exercised voluntarily. -/
def since2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 } }
    general :=
      { name := "voluntary-vote"
        summary := "Any voter, under the Constitution of 2019."
        basis := [a205, a204]
        outcome := fun _ _ => .determined { duty := .voluntary } [a205, a204] } }

/-- Cuba's compulsory voting cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2019] }

end OWL.World.CU.Cells.CivicCompulsoryVoting
