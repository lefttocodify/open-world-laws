import OWL.World.ES.Cells.TaxVatStandardRate.Local

/-!
# Spain's standard rate of consumption tax: the encoding

The Law 37/1992 on value added tax, in force from 1 January 1993, charges the tax on the deliveries
of goods and services by businesses and professionals. Its article 90 sets the general rate: 15 per
cent from 1 January 1993; 16 per cent from 1 January 1995, the day from which article 78 of the Law
41/1994 gives the new wording effect; 18 per cent from 1 July 2010, the day article 79 of the Law
26/2009 names; and 21 per cent from 1 September 2012, the day article 23 of the Real Decreto-ley
20/2012 names. The mirror dates the wordings of 16 and 21 per cent 20 January 1995 and 15 July 2012,
the days on which it dates the wordings of the norms that wrote them. Each version from such a day
also cites the clause that names it.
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
cent. The version from 1 January 1995 cites it. -/
def a90in1995 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "1995-01-20"
    language := "es"
    quote := "El Impuesto se exigirá al tipo del 16 por 100, salvo lo dispuesto en el artículo \
      siguiente." }

/-- Law 41/1994, article 78: the new wording of article 90.Uno has effect from 1 January 1995. -/
def effect1995 : Cite :=
  { source := "ES", provision := "boe-a-1994-28967/articulo-78", version := "1995-01-20"
    language := "es"
    quote := "Con efectos a partir del día 1 de enero de 1995 se da nueva redacción a los \
      siguientes preceptos de la Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor \
      Añadido: Primero. Se modifica el apartado uno del artículo 90, que quedará redactado de la \
      siguiente forma: «Uno. El Impuesto se exigirá al tipo del 16 por 100, salvo lo dispuesto en \
      el artículo siguiente.»" }

/-- Law 37/1992, article 90.Uno, from 1 July 2010: 18 per cent. -/
def a90in2010 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "2010-07-01"
    language := "es"
    quote := "El Impuesto se exigirá al tipo del 18 por ciento, salvo lo dispuesto en el artículo \
      siguiente." }

/-- Law 26/2009, article 79: the new wording of article 90.Uno has effect from 1 July 2010. -/
def effect2010 : Cite :=
  { source := "ES", provision := "boe-a-2009-20765/articulo-79", version := "2010-01-01"
    language := "es"
    quote := "Con efectos desde el 1 de julio de 2010 y vigencia indefinida, se introducen las \
      siguientes modificaciones en la Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor \
      Añadido. Uno. Se modifica el apartado uno del artículo 90, que queda redactado de la \
      siguiente forma: «Uno. El Impuesto se exigirá al tipo del 18 por ciento, salvo lo dispuesto \
      en el artículo siguiente.»" }

/-- Law 37/1992, article 90.Uno, in the wording that the mirror dates 15 July 2012: 21 per cent.
The version from 1 September 2012 cites it. -/
def a90in2012 : Cite :=
  { source := "ES", provision := "boe-a-1992-28740/articulo-90", version := "2012-07-15"
    language := "es"
    quote := "El impuesto se exigirá al tipo del 21 por ciento, salvo lo dispuesto en el artículo \
      siguiente." }

/-- Real Decreto-ley 20/2012, article 23, its opening: its changes to the Law 37/1992 have effect
from 1 September 2012. -/
def effect2012 : Cite :=
  { source := "ES", provision := "boe-a-2012-9364/articulo-23", version := "2012-07-15"
    language := "es"
    quote := "Con efectos desde 1 de septiembre de 2012 se introducen las siguientes \
      modificaciones en la Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor \
      Añadido:" }

/-- Real Decreto-ley 20/2012, article 23, item Dos: one of those changes is the new wording of
article 90.Uno, 21 per cent. -/
def item2012 : Cite :=
  { source := "ES", provision := "boe-a-2012-9364/articulo-23", version := "2012-07-15"
    language := "es"
    quote := "Dos. Se modifica el apartado uno del artículo 90, que queda redactado de la \
      siguiente forma: «Artículo 90. Tipo impositivo general. Uno. El impuesto se exigirá al tipo \
      del 21 por ciento, salvo lo dispuesto en el artículo siguiente.»" }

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

/-- From 1 January 1995 to 30 June 2010: 16 per cent, from the day article 78 of the Law 41/1994
names. -/
def since1995 : Rule Local Answer :=
  { inForce := { start := { year := 1995, month := 1, day := 1 },
                 stop := some { year := 2010, month := 6, day := 30 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in1995, effect1995]
        outcome := fun _ _ =>
          .determined { rate := { num := 16, den := 100 } } [a90in1995, effect1995] } }

/-- From 1 July 2010 to 31 August 2012: 18 per cent, from the day article 79 of the Law 26/2009
names. The version from 1 September 2012, the day article 23 of the Real Decreto-ley 20/2012 names,
ends it, and not the mirror's 14 July 2012. -/
def since2010 : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 7, day := 1 },
                 stop := some { year := 2012, month := 8, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in2010, effect2010]
        outcome := fun _ _ =>
          .determined { rate := { num := 18, den := 100 } } [a90in2010, effect2010] } }

/-- From 1 September 2012: 21 per cent, from the day article 23 of the Real Decreto-ley 20/2012
names. -/
def since2012 : Rule Local Answer :=
  { inForce := { start := { year := 2012, month := 9, day := 1 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies."
        basis := [a1, a90in2012, effect2012, item2012]
        outcome := fun _ _ =>
          .determined { rate := { num := 21, den := 100 } } [a90in2012, effect2012, item2012] } }

/-- Spain's standard rate of consumption tax cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1993, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1993, since1995, since2010, since2012] }

end OWL.World.ES.Cells.TaxVatStandardRate
