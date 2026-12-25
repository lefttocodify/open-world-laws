import OWL.World.CU.Cells.TaxVatStandardRate.Encoding

/-!
# Cuba's standard rate of consumption tax: the cases of review 653

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The facts are those of the cell's
`Local.lean`, which the reading allows. The system told the reader the titles of two commits of
this cell before the cases were written; `NOTES.md` says which.

Where the text states a rate for the sale, a case pins it. Where it states none, or leaves the
rate to the Minister of Finance and Prices, a case only says that the cell gives none, without
saying which outcome it gives instead.
-/

namespace OWL.World.CU.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- A retail sale of goods in Cuban pesos, with no digital channel and no simplified regime. -/
def r653_goods : Seller → Local :=
  fun s => { seller := s, supply := .goods, money := .pesos, wholesale := false, direct := false,
             digital := false, simplified := false }

def r653_service : Seller → Local :=
  fun s => { seller := s, supply := .service, money := .pesos, wholesale := false,
             direct := false, digital := false, simplified := false }

def r653_catering : Seller → Local :=
  fun s => { seller := s, supply := .catering, money := .pesos, wholesale := false,
             direct := false, digital := false, simplified := false }

def r653_cuc : Seller → Supply → Local :=
  fun s p => { seller := s, supply := p, money := .convertible, wholesale := false,
               direct := false, digital := false, simplified := false }

def r653_bulk : Seller → Bool → Local :=
  fun s b => { seller := s, supply := .goods, money := .pesos, wholesale := true, direct := b,
               digital := false, simplified := false }

def r653_digital : Local :=
  { seller := .company, supply := .goods, money := .pesos, wholesale := false, direct := false,
    digital := true, simplified := false }

def r653_quota : Local :=
  { seller := .person, supply := .service, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := true }

def r653_is : Date → Local → Ratio → Bool :=
  fun d l r => (cell.fire d l).2.value?.any (fun a => a.rate.equal r)

def r653_none : Date → Local → Bool :=
  fun d l => !(cell.fire d l).2.value?.any (fun _ => true)

/-- Ley 114 article 58: retail goods in pesos stay under the Minister's rules. -/
theorem r653_company_goods_first_day :
    r653_none { year := 2013, month := 1, day := 1 }
      (r653_goods .company) = true := by
  and_intros <;> rfl

/-- Ley 117 article 65 and third special provision: the Minister's rates. -/
theorem r653_company_goods_2014 :
    r653_none { year := 2014, month := 6, day := 1 }
      (r653_goods .company) = true := by
  and_intros <;> rfl

/-- Ley 119 article 77 leaves the rate to the Minister. -/
theorem r653_company_goods_2015 :
    r653_none { year := 2015, month := 6, day := 1 }
      (r653_goods .company) = true := by
  and_intros <;> rfl

/-- Ley 122 article 87 leaves the rate to the Minister. -/
theorem r653_company_goods_2017 :
    r653_none { year := 2017, month := 6, day := 1 }
      (r653_goods .company) = true := by
  and_intros <;> rfl

/-- Ley 130 article 88 leaves the rate to the Minister. -/
theorem r653_company_goods_2020_last_day :
    r653_none { year := 2020, month := 12, day := 31 }
      (r653_goods .company) = true := by
  and_intros <;> rfl

/-- Ley 137 article 78: legal persons pay ten per cent on retail sales. -/
theorem r653_company_goods_2021 :
    r653_is { year := 2021, month := 1, day := 1 } (r653_goods .company)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 164 article 76: ten per cent. -/
theorem r653_company_goods_2024 :
    r653_is { year := 2024, month := 6, day := 1 } (r653_goods .company)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 181 article 58: ten per cent. -/
theorem r653_company_goods_2026 :
    r653_is { year := 2026, month := 12, day := 25 } (r653_goods .company)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- No rate is stated for a company's service in pesos in 2015. -/
theorem r653_company_service_2015 :
    r653_none { year := 2015, month := 6, day := 1 }
      (r653_service .company) = true := by
  and_intros <;> rfl

/-- Ley 125 article 85 leaves the rate to the Minister. -/
theorem r653_company_service_2018 :
    r653_none { year := 2018, month := 6, day := 1 }
      (r653_service .company) = true := by
  and_intros <;> rfl

/-- Ley 144 article 78: ten per cent on services to the population. -/
theorem r653_company_service_2022 :
    r653_is { year := 2022, month := 6, day := 1 } (r653_service .company)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 114 first special provision: no sales tax on a company's retail goods in CUC. -/
theorem r653_goods_cuc_2013 :
    r653_none { year := 2013, month := 6, day := 1 }
      (r653_cuc .company .goods) = true := by
  and_intros <;> rfl

/-- Ley 113 article 150: ten per cent on services to the population in CUC. -/
theorem r653_service_cuc_2013 :
    r653_is { year := 2013, month := 6, day := 1 } (r653_cuc .company .service)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 117 article 63: ten per cent in CUC. -/
theorem r653_tourism_goods_2014 :
    r653_is { year := 2014, month := 1, day := 1 } (r653_cuc .tourism .goods)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 126 article 89: ten per cent in CUC. -/
theorem r653_tourism_service_2019 :
    r653_is { year := 2019, month := 6, day := 1 } (r653_cuc .tourism .service)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 125 article 87 names the companies attended by the four bodies. -/
theorem r653_attended_goods_2018 :
    r653_is { year := 2018, month := 6, day := 1 } (r653_cuc .attended .goods)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 113 article 151: ten per cent on catering, in every money and for all. -/
theorem r653_catering_2013 :
    r653_is { year := 2013, month := 6, day := 1 } (r653_catering .company)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Before 2017 no budget law sets apart commerce and catering groups. -/
theorem r653_commerce_catering_2016 :
    r653_is { year := 2016, month := 12, day := 31 } (r653_catering .commerce)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 122 article 88: twenty-five per cent. -/
theorem r653_commerce_catering_2017 :
    r653_is { year := 2017, month := 1, day := 1 } (r653_catering .commerce)
      { num := 25, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 130 article 89: twenty-five per cent. -/
theorem r653_commerce_catering_2020 :
    r653_is { year := 2020, month := 12, day := 31 } (r653_catering .commerce)
      { num := 25, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 137 names no rate of twenty-five: its article 78 gives ten. -/
theorem r653_commerce_catering_2021 :
    r653_is { year := 2021, month := 1, day := 1 } (r653_catering .commerce)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 114 first special provision: no sales tax on wholesale. -/
theorem r653_wholesale_2013 :
    r653_none { year := 2013, month := 6, day := 1 }
      (r653_bulk .company true) = true := by
  and_intros <;> rfl

/-- Ley 117 first special provision: no sales tax on wholesale. -/
theorem r653_wholesale_2014 :
    r653_none { year := 2014, month := 12, day := 31 }
      (r653_bulk .company true) = true := by
  and_intros <;> rfl

/-- Ley 119 article 80: a general rate of two per cent. -/
theorem r653_wholesale_2015 :
    r653_is { year := 2015, month := 1, day := 1 } (r653_bulk .company false)
      { num := 2, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 125 article 94: two per cent for goods going at once to consumption. -/
theorem r653_wholesale_direct_2018 :
    r653_is { year := 2018, month := 6, day := 1 } (r653_bulk .company true)
      { num := 2, den := 100 } = true := by
  and_intros <;> rfl

/-- Decreto-Ley 21/2020 repeals article 137, and no budget law states a rate. -/
theorem r653_wholesale_2021 :
    r653_none { year := 2021, month := 1, day := 1 }
      (r653_bulk .company true) = true := by
  and_intros <;> rfl

/-- No rate is stated for a company's wholesale. -/
theorem r653_wholesale_2025 :
    r653_none { year := 2025, month := 6, day := 1 }
      (r653_bulk .company true) = true := by
  and_intros <;> rfl

/-- Ley 113 article 138: ten per cent. -/
theorem r653_person_goods_2013 :
    r653_is { year := 2013, month := 1, day := 1 } (r653_goods .person)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 113 article 149: ten per cent. -/
theorem r653_person_service_2013 :
    r653_is { year := 2013, month := 6, day := 1 } (r653_service .person)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 137 article 80: ten per cent. -/
theorem r653_person_goods_2021 :
    r653_is { year := 2021, month := 6, day := 1 } (r653_goods .person)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 113 article 60: one quota in place of these taxes and the income tax. -/
theorem r653_person_quota_2019 :
    r653_none { year := 2019, month := 6, day := 1 }
      r653_quota = true := by
  and_intros <;> rfl

/-- Ley 114 article 59: ten per cent. -/
theorem r653_cooperative_goods_2013 :
    r653_is { year := 2013, month := 6, day := 1 } (r653_goods .cooperative)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 126 article 98: ten per cent. -/
theorem r653_cooperative_service_2019 :
    r653_is { year := 2019, month := 6, day := 1 } (r653_service .cooperative)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 144 article 81: ten per cent. -/
theorem r653_association_service_2022 :
    r653_is { year := 2022, month := 1, day := 1 } (r653_service .association)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 144 article 78 includes micro, small and medium companies. -/
theorem r653_small_goods_2022 :
    r653_is { year := 2022, month := 6, day := 1 } (r653_goods .small)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 157 article 77: ten per cent on the total of their sales. -/
theorem r653_small_wholesale_2023 :
    r653_is { year := 2023, month := 1, day := 1 } (r653_bulk .small false)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 181 article 60: ten per cent for local development projects. -/
theorem r653_project_goods_2026 :
    r653_is { year := 2026, month := 6, day := 1 } (r653_goods .project)
      { num := 10, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 144 article 82: the Minister sets the rate of digital sales, up to ten per cent. -/
theorem r653_digital_2022 :
    r653_none { year := 2022, month := 6, day := 1 }
      r653_digital = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.TaxVatStandardRate
