import OWL.Core.Money

/-!
# Rate schedules

A tax whose rate depends on the amount, such as a corporate income tax of 19 per cent on profit up
to 200,000 and 25.8 per cent above, is a `Schedule`: bands in increasing order of where they
start, each with its rate. In a marginal schedule each rate applies to the part of the amount
within its band, as in most income taxes; otherwise the rate of the band an amount falls in
applies to all of it.

A schedule carries a proof, found by `decide +kernel`, that it has a band, that the first band
starts at zero, that the bands start in increasing order and that every start is in the same
currency. Two schedules mean the same when their bands start at the same amounts with rates equal
as fractions, and both are marginal or neither is.

What a later lint relies on: a schedule in a cell is a literal structure instance whose bands are
literal `Band` instances with literal amounts and ratios, so the number check can find every start
and rate in the quoted text.
-/

namespace OWL

/-- One band of a schedule: the rate that applies from an amount up to the next band's start. -/
structure Band where
  /-- The amount from which the rate applies. -/
  above : Money
  /-- The rate. -/
  rate : Ratio
  deriving DecidableEq, Repr

namespace Band

/-- Whether bands follow `last` in increasing order of their starts, in its currency. -/
def follow (last : Band) : List Band → Bool
  | [] => true
  | next :: rest =>
    next.above.currency == last.above.currency && last.above.minor < next.above.minor &&
      follow next rest

/-- Whether bands make a schedule: at least one, the first starting at zero, in increasing order
and one currency. -/
def valid : List Band → Bool
  | [] => false
  | first :: rest => first.above.minor == 0 && follow first rest

/-- Whether two bands start at the same amount with rates equal as fractions. -/
def equal (a b : Band) : Bool :=
  a.above == b.above && a.rate.equal b.rate

end Band

/-- A schedule of rates by amount. -/
structure Schedule where
  /-- The bands, in increasing order of where they start; the first starts at zero. -/
  bands : List Band
  /-- Whether each rate applies only to the part of the amount within its band, rather than the
  rate of the band an amount falls in applying to all of it. -/
  marginal : Bool
  /-- The proof that the bands start at zero, in increasing order, in one currency. -/
  ok : Band.valid bands = true := by decide +kernel
  deriving DecidableEq, Repr

namespace Schedule

/-- The rate of the band an amount falls in: the last band that starts at or below it, when the
amount is in the schedule's currency. -/
def rateFor? (s : Schedule) (amount : Money) : Option Ratio :=
  ((s.bands.filter (fun b =>
    b.above.currency == amount.currency && b.above.minor ≤ amount.minor)).getLast?).map (·.rate)

/-- Under 19 per cent to 200,000 and 25.8 per cent above, a profit of 100,000 falls in the first
band and one of 300,000 in the second. -/
theorem two_bands :
    let s : Schedule :=
      { bands :=
          [ { above := { minor := 0, currency := "ZZD" }, rate := { num := 19, den := 100 } },
            { above := { minor := 20000000, currency := "ZZD" }
              rate := { num := 258, den := 1000 } } ]
        marginal := true }
    s.rateFor? { minor := 10000000, currency := "ZZD" } = some { num := 19, den := 100 } ∧
    s.rateFor? { minor := 30000000, currency := "ZZD" } = some { num := 258, den := 1000 } := by
  decide +kernel

end Schedule

/-- A band holds no blocker. -/
instance : HasBlockers Band := HasBlockers.plain Band
/-- A schedule holds no blocker. -/
instance : HasBlockers Schedule := HasBlockers.plain Schedule
/-- Bands mean the same as `Band.equal` says. -/
instance : Same Band := ⟨Band.equal⟩
/-- Schedules mean the same when their bands do, place by place, and both are marginal or neither
is. -/
instance : Same Schedule := ⟨fun a b => Same.same a.bands b.bands && a.marginal == b.marginal⟩

end OWL
