import OWL.World.ES.Cells.TaxVatStandardRate.Local

/-!
# Spain's standard rate of consumption tax: the encoding

The Law 37/1992 on value added tax, in force from 1 January 1993, charges the tax on the deliveries
of goods and services by businesses and professionals. Its article 90 sets the general rate: 15 per
cent from 1 January 1993, 16 per cent in the wording that the text mirror dates 20 January 1995, 18
per cent from 1 July 2010, and 21 per cent in the wording that the mirror dates 15 July 2012. The
mirror dates those two wordings by the first day of the norm that wrote each, and holds neither
norm. A reader of the official gazette found that the 16 per cent took effect from 1 January 1995
and the 21 per cent from 1 September 2012. So the days from 1 to 19 January 1995 and from 15 July
to 31 August 2012 are gaps, and the 21 per cent is given from 1 September 2012.
-/

namespace OWL.World.ES.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- Law 37/1992, article 1: the tax falls on consumption, and is charged on the deliveries of goods
and services by businesses and professionals. -/
def a1 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-1", version := "1993-01-01"
    language := "es"
    quote := "El Impuesto sobre el Valor Añadido es un tributo de naturaleza indirecta que recae \
      sobre el consumo y grava, en la forma y condiciones previstas en esta Ley, las siguientes \
      operaciones: a) Las entregas de bienes y prestaciones de servicios efectuadas por \
      empresarios o profesionales." }

/-- Law 37/1992, article 90.Uno, as first worded: 15 per cent. -/
def a90in1993 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "1993-01-01"
    language := "es"
    quote := "El impuesto se exigirá al tipo del 15 por 100, salvo lo dispuesto en el artículo \
      siguiente." }

/-- Law 37/1992, article 90.Uno, in the wording that the mirror dates 20 January 1995: 16 per
cent. -/
def a90in1995 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "1995-01-20"
    language := "es"
    quote := "El Impuesto se exigirá al tipo del 16 por 100, salvo lo dispuesto en el artículo \
      siguiente." }

/-- Law 37/1992, article 90.Uno, from 1 July 2010: 18 per cent. -/
def a90in2010 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "2010-07-01"
    language := "es"
    quote := "El Impuesto se exigirá al tipo del 18 por ciento, salvo lo dispuesto en el artículo \
      siguiente." }

/-- Law 37/1992, article 90.Uno, in the wording that the mirror dates 15 July 2012: 21 per cent.
The version from 1 September 2012 cites it. -/
def a90in2012 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "2012-07-15"
    language := "es"
    quote := "El impuesto se exigirá al tipo del 21 por ciento, salvo lo dispuesto en el artículo \
      siguiente." }

/-- The Law 41/1994, which gave article 90.Uno its rate of 16 per cent and says from which day,
and which the text mirror does not hold. -/
def budget1995 : Blocker :=
  .gap "the Law 41/1994, the budget for 1995, published as the gazette entry BOE-A-1994-28967, \
    which gave article 90 of the Law 37/1992 its rate of 16 per cent and says from which day it \
    took effect, and which the text mirror does not hold"

/-- The Real Decreto-ley 20/2012, which gave article 90.Uno its rate of 21 per cent and says from
which day, and which the text mirror does not hold. -/
def decree2012 : Blocker :=
  .gap "the Real Decreto-ley 20/2012, published as the gazette entry BOE-A-2012-9364, which gave \
    article 90 of the Law 37/1992 its rate of 21 per cent and says from which day it took effect, \
    and which the text mirror does not hold"

/-- From 1 January 1993 to 31 December 1994: 15 per cent. -/
def since1993 : Rule Local Answer :=
  { inForce := { start := { year := 1993, month := 1, day := 1 },
                 stop := some { year := 1994, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in1993]
        outcome := fun _ _ => .determined { rate := { num := 15, den := 100 } } [a90in1993] } }

/-- From 1 to 19 January 1995 the rate waits for the Law 41/1994. The branch cites article 1,
and no wording of article 90. -/
def early1995 : Rule Local Answer :=
  { inForce := { start := { year := 1995, month := 1, day := 1 },
                 stop := some { year := 1995, month := 1, day := 19 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies, from 1 to 19 January 1995."
        basis := [a1]
        outcome := fun _ _ => .undetermined [budget1995] } }

/-- From 20 January 1995 to 30 June 2010: 16 per cent. -/
def since1995 : Rule Local Answer :=
  { inForce := { start := { year := 1995, month := 1, day := 20 },
                 stop := some { year := 2010, month := 6, day := 30 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in1995]
        outcome := fun _ _ => .determined { rate := { num := 16, den := 100 } } [a90in1995] } }

/-- From 1 July 2010 to 14 July 2012: 18 per cent. -/
def since2010 : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 7, day := 1 },
                 stop := some { year := 2012, month := 7, day := 14 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in2010]
        outcome := fun _ _ => .determined { rate := { num := 18, den := 100 } } [a90in2010] } }

/-- From 15 July to 31 August 2012 the rate waits for the Real Decreto-ley 20/2012. The branch
cites article 1, and no wording of article 90. -/
def summer2012 : Rule Local Answer :=
  { inForce := { start := { year := 2012, month := 7, day := 15 },
                 stop := some { year := 2012, month := 8, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies, from 15 July to 31 August 2012."
        basis := [a1]
        outcome := fun _ _ => .undetermined [decree2012] } }

/-- From 1 September 2012: 21 per cent. -/
def since2012 : Rule Local Answer :=
  { inForce := { start := { year := 2012, month := 9, day := 1 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in2012]
        outcome := fun _ _ => .determined { rate := { num := 21, den := 100 } } [a90in2012] } }

/-- Spain's standard rate of consumption tax cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1993, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1993, early1995, since1995, since2010, summer2012, since2012] }

end OWL.World.ES.Cells.TaxVatStandardRate
