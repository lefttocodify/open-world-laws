# Core

Core is the set of shared types that every topic and every cell builds on. It lives in `OWL/Core/`, one idea per file, and `OWL/Core.lean` imports every module. Core imports only other Core modules and Lean's own prelude: never Lean's meta-programming library, which only the checks in `OWL/Audit/` may import.

This is Core 0.11, tagged `core-v0.11.0`: the version the pilot and the closed beta are built on. Core 0.9 (`core-v0.9.0`) was the first Core that all 43 launch topics were defined on; 0.10 (`core-v0.10.0`) made the six changes those topics showed were needed before cells for a real country are written; and 0.11 adds a day as the text counts it, `Period.unqualifiedDay`, which the first cells for a real country showed was needed. No cell changes for it, but a new constructor breaks any match on `Period` that lists its constructors, so Core takes a new minor version. Its names can still change, by proposal, until Core 1.0, and a pull request that changes one migrates every cell that uses it. Below, "Core v0" names the first version of this Core, as the plan sketched it.

## What each type is for

| Module | Names | What it is for |
| --- | --- | --- |
| `Date` | `Date`, `Date.le`, `Date.lt`, `Date.follows` | One day of the Gregorian calendar, the date of the facts a rule is asked about. An impossible date does not type-check. |
| `InForce` | `InForce`, `InForce.contains`, `InForce.chain` | A period of days, both ends included; a version of a rule, an interaction record and a cell's coverage each have one. `chain` checks that a cell's versions follow one another and cover it. |
| `Cite` | `Cite` | One version of one provision in one language in the text mirror, and the exact words relied on. |
| `Blocker` | `Unwritten`, `Blocker` | What stands between a question and its answer: a point left to a person, a fact not supplied, written law not encoded, or law that is not written. |
| `Outcome` | `Target`, `Outcome`, `Outcome.value?`, `Outcome.map`, `Outcome.bind`, `Outcome.cite` | The answer to a legal question, in one of five cases: determined, undetermined, not applicable, no rule, delegated. |
| `Combine` | `Outcome.not`, `Outcome.and`, `Outcome.or`, `Outcome.all`, `Outcome.any` | Yes-or-no outcomes combined in three-valued logic. |
| `Gaps` | `HasBlockers`, `blockersOf`, `gapsOf`, `isPartial`, `humanPoints` | One way to ask any answer what still stands in its way, however deep its outcomes are nested. |
| `Same` | `Same`, `Same.sets`, `Same.outcomesBy` | Comparison of answers by meaning, not by form, and of lists whose order means nothing. |
| `Period` | `Period` | The unit a rate is paid per or a duration is counted in, with calendar days and working days told apart, a working day with the number of them in the law's week, and, for a duration alone, a day as the text counts it where the text says neither. |
| `Money` | `Money`, `Rate`, `Rate.compare?`, `Rounding`, `RoundingMode`, `Money.scale`, `Rate.scale` | An amount in the currency's minor unit, and an amount per period in the law's own unit; an amount multiplied by a ratio and rounded as stated. |
| `Ratio` | `Ratio` | A share kept exact as a numerator and a denominator above zero. |
| `Schedule` | `Band`, `Schedule`, `Schedule.rateFor?` | Rates by amount: bands in increasing order, each with its rate, applied to the part of the amount within the band or to the whole of it. |
| `Duration` | `Duration`, `Duration.weeks?`, `TimeRate` | A length of time in the law's own unit, and a length of time per period, such as 40 hours a week or 30 days a year; a duration as a number of weeks, for queries. |
| `Age` | `Age`, `Age.inMonths`, `Cohort`, `Cohorts`, `Cohorts.outcome` | An age in whole years and months, such as 66 years and 4 months; and a schedule of ages by date of birth, its rows in order of birth with no overlap, each citing its text. |
| `Vote` | `VoteBase`, `Bound`, `VoteThreshold`, `VoteThreshold.passes` | The majority a decision needs: a share, what it is a share of, and whether it must be reached or passed. |
| `Count` | `Count`, `Size`, `Size.allows` | How many people a step needs on its side, as a number or a share of a base; and how many members a body has, exactly, at least, at most or between two numbers. |
| `Actor` | `Actor` | One list of the bodies the launch topics refer to, so comparisons can line them up: the branches of government, the offices the appointment topics ask about, and who else takes part in procedures. |
| `Step` | `Mover`, `Lapse`, `Step`, `Step.equal` | One step of a procedure: who may start it, a vote with the thresholds and the quorum it needs, an election among candidates, an actor's decision, a consultation, a competitive examination, a draw by lot, a period to wait, a deadline with what follows when it passes, or a general election. Procedures are lists of steps, so that every procedure topic and every jurisdiction says them alike. |
| `Tenure` | `Limit`, `Tenure` | How long the holder of an office serves: the length of a term, the age at which the holder must leave, how many terms one person may serve, and an actor whose own term ends the holder's. |
| `Appointment` | `Nomination`, `Removal`, `Appointment`, `Route` | The five questions every appointment topic asks of an office: who may put a name forward, who appoints, who must confirm, how long the holder serves, and how a holder may be removed; and the seats on a body that each route fills. |
| `Selection` | `Selection` | How the holder of an office, or a seat in a chamber, is chosen: elected by the voters, elected by a body, appointed, by birth, or by holding another office. |
| `Right` | `Right` | One list of the rights topics name, such as those an emergency cannot suspend, so cells name them alike. |
| `Matter` | `Extent`, `Matter` | One list of the matters a law may deal with, such as those a decree or a referendum may not touch; the constitution among them says how much of it: any part, the whole at once, or a part the text names. |
| `Among` | `Among`, `Among.equal` | Only these, or all but these: what a power reaches, as a list of what it may reach or of what it may not, over one of Core's lists such as `Right` or `Matter`. |
| `OpenList` | `OpenList`, `OpenList.equal` | A list that is partly written: the items a text names, determined with the citations of the outcome that holds the list, and the others as an outcome of their own. |
| `Group` | `Group` | One list of the groups of people topics name, such as those excluded from voting or exempt from a duty. |
| `Ident` | `Ident.kebab`, `Ident.topicId` | The spelling rules for branch names and topic ids, checked inside Lean. |
| `Rule` | `Branch`, `Exception`, `Precedence`, `Rule`, `Rule.fire`, `Rule.branches` | One dated version of a cell's rule, as data: a general branch and named exceptions, each citing its text, with the precedence the text gives. |
| `Topic` | `NoFacts`, `Topic` | The standard question, its facts, what silence means, and the shape of the answer. |
| `Need` | `Need`, `Given`, `Given.missing` | An answer a cell takes from another cell, for the standard facts or facts of its own, and the typed table of those answers. |
| `Cell` | `Cell`, `Placed`, `Need.fill` | One jurisdiction's law on one topic, by date; a cell with its needs filled; the composition of cells. |
| `Listed` | `Listed` | A type whose values can all be listed, such as a topic's narrowing checklist. |
| `Narrowed` | `Effect`, `Accounted`, `Narrowed` | The answer for a topic whose headline other laws can narrow: the headline, every kind on the checklist accounted for, and the effective answer. |
| `Interaction` | `Mode`, `Interaction`, `Mode.allows`, `Target.reaches` | How a higher tier's rule binds a lower tier, recorded with its citation; and which jurisdictions a rule left to the tiers below reaches. |

Each module's comment says what a later lint will rely on in that module.

## The seven agreed changes

The Core code printed in the plan was compiled before seven changes were agreed. Core v0 makes all seven.

| Change | Where it landed |
| --- | --- |
| 1. Rules over time, and precedence between exceptions | A `Cell` holds `versions : List (Rule Local t.Answer)`, each `Rule` with its own `inForce`. The proof `Cell.timeline` (`InForce.chain`) makes the versions follow one another day after day and cover every day the cell covers. `Rule.precedence` lists `Precedence` entries, each citing the text that says which exception prevails; `Rule.fire` falls to the `conflict` gap only where none does. |
| 2. Every branch cites its text | `Branch` has `basis`, the citations it rests on, and `searched`, the searches it rests on where no text says anything; the proof `grounded` requires one of the two to be not empty. It also has `summary`, a plain-language summary for display. `Rule.named` proves every summary is written. Each module comment says which values the lint reads as literals. |
| 3. Checklists that can be listed | The class `Listed`: `all`, with proofs that it is `complete` and `distinct`. `Narrowed` requires `[Listed Kind]`, and `Narrowed.accounted` walks the checklist in order. |
| 4. Facts from other cells, typed | `Need` names the cell whose answer is taken; `Given needs` is the typed table of those answers, one `Outcome` per need with that topic's answer type. `Cell.fromStandard` reads it; `Placed` and `Need.fill` compose cells. A missing answer is the fact blocker `cell:<id>`. The cycle check is CI's, over the `needs` of every `cell.toml`. |
| 5. Gaps and comparison | `HasBlockers` with `blockersOf`, `gapsOf`, `isPartial` and `humanPoints`, in `Gaps`; `Same` in `Same`. Core gives instances for Lean's types, lists, options, outcomes and its own vocabulary; a ratio, a duration and a vote threshold compare by value. |
| 6. Invariants in the types | `Ratio.positive`, `InForce.ok` and the `cited` proof of `Outcome.determined`, as agreed, and more: see below. |
| 7. Cells under `Cells/` | A cell's folder is `OWL/World/<jurisdiction>/Cells/<Topic>/`. Its modules are `OWL.World.<jurisdiction>.Cells.<Topic>.Local`, `.Encoding` and `.Cases`, and its namespace is `OWL.World.<jurisdiction>.Cells.<Topic>`. |

### Invariants beyond the three agreed

Each is a proof field filled by a tactic when the value is written out, so a cell never writes a proof by hand, and the export leaves proofs out.

- `Date.ok`: the day exists.
- `Outcome`: an undetermined answer lists a blocker; a not applicable or delegated answer cites a provision; a "no rule" answer lists a search.
- `Accounted`: a found condition cites a provision; a search lists what was searched.
- `Branch.grounded`: a branch cites a provision or lists a search.
- `Precedence.cited`, `Interaction.cited`: each cites a provision.
- `VoteThreshold.valid`: the share is above zero and not above one.
- `Step`: an initiative names a mover, and a vote a threshold to pass.
- `Limit.total`, `Limit.consecutive`: a limit allows at least one term.
- `Nomination.only`, `Removal`: a nomination names a mover, and is not the candidate alone, `[.actor .person]`, which is `application`; a way to remove a holder names a step.
- `Count.number`: a number of people is above zero. `Size`: every number in a size is above zero, and the least of a range is below the most.
- `Schedule.ok`: a schedule's bands start at zero, in increasing order, in one currency.
- `Age.ok`: an age's months are fewer than twelve. `Rounding.positive`: a rounding's step is above zero.
- `Cohorts.ok`: a schedule by date of birth has a row, no row ends before it starts, and each row starts after the one before ends.
- `Rule.named`: branch names are kebab-case, unique in the rule and not reserved; summaries are written; each precedence entry names two different exceptions of the rule and is not contradicted by one the other way round.
- `Topic.ok`: the id is a topic id, the version is at least 1, and the title, question and statement of silence are written.
- `Cell.distinct`: a cell's needs do not name the cell itself and do not repeat.

## Decisions made in Core v0

Where the plan's sketch did not compile as needed, or two requirements pulled against each other, these are the choices made.

- **Exceptions and the general branch.** The plan's `Branch` had an `applies` condition, which the general branch ignored. Here a `Branch` has none, and an `Exception` extends `Branch` with `applies`. The general branch fires when no exception applies.
- **Reserved branch names.** Core itself answers with two branch names, `conflict` and `outside-coverage`, the values the cell contract allows beside a cell's own names. No rule may use them.
- **Precedence is not chained.** Where several exceptions apply, the one that an entry says prevails over every other applying exception fires. If `a` prevails over `b` and `b` over `c`, `a` does not prevail over `c` unless an entry says so; otherwise the answer is the conflict gap. Core never infers an order the text does not state.
- **Combining outcomes.** The plan asks both that a not applicable, "no rule" or delegated part be carried through with its citation, and that every blocker be kept. An outcome holds one case, so both cannot hold when such a part meets an undetermined one. The undetermined part wins and keeps every blocker, so an answer with an open blocker is never reported as finished; the other part is not shown. When no part is undetermined, the first such part is carried through as it is. A blocker that records the part not shown is left for a later version of Core, because it changes the cell contract. `all` and `any` take a list that is not empty, because an empty conjunction would be a determined answer with nothing to cite.
- **What partial means.** `isPartial` is true when a gap or a fact blocker remains, as the plan defines the partial flag. Human and outside blockers are finished answers.
- **Comparing undetermined answers.** Two undetermined answers mean the same when they give the same kinds of reason: both leave a point to a person, both have gaps, both lack the same fact, or both rest on the same kind of unwritten law. Wording and citations are not compared.
- **Vote thresholds have a bound.** "At least two thirds" and "more than half" differ in whether the share must be reached or passed, which decides real votes: with 100 votes cast, half is 50 and more than half is 51. `VoteThreshold` gains `bound`, `atLeast` or `moreThan`, with no default, so every threshold says which. The cell contract's example of a threshold gains a `bound` key.
- **What a need receives.** A `Need` receives the other cell's answer to its topic's question for the need's `facts`, which are the topic's standard facts unless the need names others, as a visa threshold set as a multiple of the minimum wage of a young worker would. A cell takes one answer from each other cell, since `cell.toml` lists the cells it needs by id, once each.
- **Composition is outside cells.** No cell imports another. A cell reads the answers it needs from `Given`, and a case can give them directly in the cell's local facts. `Placed` and `Need.fill` compose cells, and a need is only ever filled from a cell of the jurisdiction it names.
- **Topics say more.** A `Topic` has a title, the standard question in words, and what silence means, beside the plan's id, version, facts and answer, and brings instances of `HasBlockers` and `Same` for its answer type.
- **Checks on strings and long lists run in the kernel.** The invariants that compare strings, `Rule.named`, `Topic.ok` and `Cell.distinct`, and the timeline of a cell's versions, `Cell.timeline`, are proved by `decide +kernel`. The plain `decide` evaluates in the elaborator first, which exhausts its recursion limit on a long summary or question, and on a timeline of a few hundred versions: a cell with 200 yearly versions passes and one with 300 fails. With 40 versions, as a minimum wage changed every year for 40 years would have, both pass: the plain `decide` in about 10 ms, 6 in the elaborator and 4 in the kernel, and `decide +kernel` in the same 4 ms of kernel checking alone. A case may use `decide +kernel` for the same reasons; it adds no axiom.
- **A cell's versions are versions of its texts.** A new version starts where a text the rule rests on changes, as a minimum wage amended every year has a version a year. A table by calendar year inside one text, such as a pension age that rises with the year in which the pension is drawn, is read inside one version, by its branches: the text in force on any day holds every row, so a version per row would answer with the row of the day asked about, not the row the table means for the person. A version then means the same in every cell.
- **Needs are declared with `abbrev`.** Like a topic, a need is declared with `abbrev`, so that instance search sees through it to the answer type it carries.
- **A branch may rest on searches.** A "no rule" answer in a place whose law is silent on the point has no text to cite, so a branch may rest on the searches that found nothing instead: where, and for what, in the same words as the answer's own list of searches. Searches named once for both are declared with `abbrev`, like needs, so that the proofs `Branch.grounded` and the answer's `made` see through the name to the list.
- **What a "no rule" answer cites.** Its `evidence` is what was read on the point and found silent: the nearest provisions, such as an article that asks for a balanced legislature and sets no quota, or a statement by an authority that there is no rule, where one exists. It is empty where there is neither. A provision that says nothing on the point is evidence, not a basis, since it is not a rule. Core 0.9 asked for an authoritative statement alone, while the cells kept the nearest provisions there from the first, so the doc says both and the field keeps its name.
- **One shape for every appointment.** The apex court, ordinary judges, the chief prosecutor, the election body, the audit body and the ombudsman are each asked the same five questions, as one `Appointment` with an outcome per question, so that each can be settled alone and the offices line up across topics. Who may put a name forward is only certain movers, any eligible person who applies, or anyone at all. Appointing and confirming are procedures, so a nomination by the head of state and a vote of the upper chamber are written as steps that name their actors; a confirmation is the approval of a body other than the one that chooses, and an empty list where none is needed. Each way to remove a holder is a procedure open to any reason or only to a stated cause, and an empty list says that the law rules removal out. A body whose members come by different routes, such as a court with judges chosen by each chamber, lists a `Route` for each.
- **An outcome chained into another.** A need can take one field of another cell's answer, and when that field is itself an outcome, as the term in a judge's appointment is, `map` would nest one outcome in another. `Outcome.bind` chains the two, so a prosecutor's term taken from a judge's is the judge's term, or the reason there is none. When the first outcome is determined, the result is the second outcome whole: its value or its case, with its own citations, blockers, searches or target, and the first outcome's citations are dropped, since the second cites what it rests on and `Outcome.cite` adds the provision that refers to it. When the first is not determined, the second is never computed and the first is kept whole: an undetermined outcome with its blockers, and a not applicable, "no rule" or delegated one with its citations, searches or target. So blockers are never merged: the result has the blockers of exactly one of the two.
- **A route's seats are an outcome.** Part 1 gave a route a number of seats above zero. Some laws set only a maximum, as for a supreme court of a chief justice and at most so many other judges; some leave the number to another body, as for an election commission whose size the head of state fixes; and some set none. So a route's `seats` is an outcome of a `Size`, which may be `delegated` or a "no rule", and the proof that a body has members moves into `Size`: every number in a size is above zero.
- **A list that is partly written.** A text may name some items of a list and leave the others to another text, as a constitution that names who may challenge a law and adds any other person an act allows. An outcome holds one case, so such a list was a gap as a whole, and the items the text names were lost. An `OpenList` keeps them: `named` holds the items the text names, determined with the citations of the outcome that holds the list, and `rest` is an outcome of its own for the others: the empty list where the text names every item, citing it; a gap where the text that names the others is not in the mirror; delegated where a body names them. The rest's blockers are the list's, so a rest that waits for a text leaves the answer partial, while the named items stand. Two open lists mean the same when their named items are the same in any order and their rests mean the same, compared by case; where both rests are determined, the named items and the rest of each list are compared together as one set, since a list that a second text completes means what one text naming every item does. A topic uses an open list only for a list that a text may leave open, as the judicial-review topic does for who may challenge a law in force; any other list stays an outcome of a list.
- **Five ways to fill an office or a seat.** How a head of state or a chamber's members are chosen is `Selection`: by the voters, by a body, by appointment, by birth, or by holding another office. The head-of-state and legislature topics share it, so a query can count what the voters fill themselves. An electoral college is a body, `electoralCollege`, so a president chosen by electors and one chosen by the legislature are both indirect and differ by the body. A seat reserved for a group is still filled one of these ways, so reservation is not a sixth.
- **A tenure that sets nothing is for life.** `Tenure` holds what ends a holder's time in office: a term, a retirement age, and an actor whose own term ends the holder's, as a chief prosecutor may leave with the government that proposed them. A judge appointed for life has none of them, so a tenure with no field set is for life, and a term that is not written at all is the topic's `noRule`, outside the tenure. `Limit` moves into Core from the term-limit topic, so a head of state's terms and a judge's are limited alike.
- **Procedures are lists of steps.** A procedure is the list of its steps in order. A vote names one body, so a vote in each of two chambers is two steps, and a federation's ratification is a vote of `regions`. Where the text requires a vote of each of two chambers and fixes no order between them, or lets the order follow the chamber in which the proposal starts, a cell lists the lower chamber's vote first and its notes say what the texts provide; the other order is not a second procedure, since who acts and by what majority is the same. Thresholds that must hold together, such as two thirds of those present and a majority of all members, are the list `pass`; the turnout a referendum needs, or the members who must be present, is the list `quorum`. A vote decides one question, or one name, by its thresholds; an election among candidates, as when voters elect a judge, is `elect`, and the law's own electoral rule says who wins. A step that any of several may start is an `initiative` with its movers, and a mover is an actor or a count of a body's members, such as fifty deputies or 500,000 voters. No step holds other steps, so the shape of a procedure is a finite tree that the export writes by its one rule.
- **A deadline says what follows it.** A `deadline` step is a period within which the next step must come, and a `Lapse` for what the text makes follow when the period passes without it: the procedure `fails`, as a declaration lapses unless the legislature approves it in time; it `proceeds` without that step, as a chamber that stays silent is passed over or an opinion not given in time is done without; or the text states no consequence, `unstated`, as where it only tells the legislature to vote within six months. The list is closed, with no `other`. A deadline first carried only its period and read as one whose lapse ends the procedure, which not every text says.
- **A count is a number or a share.** Signatures, sponsors and the members who may move a motion are counted as an absolute number or as a share of a base, such as one tenth of the members or 1 per cent of the registered voters. A share is a `VoteThreshold`, so one type says what any share is a share of. `VoteBase` gains the valid votes, since electoral thresholds are often set as a share of them rather than of the votes cast.
- **Rounding is stated, never assumed.** An amount set as a multiple of another, such as twice the minimum wage, is computed by `Money.scale` or `Rate.scale` with a `Rounding` the cell writes down: a step of the minor unit and a direction. Money stays in whole minor units. Where the law states no rounding for a minimum a person must reach, rounding up to the minor unit loses nothing, since an amount in whole minor units reaches the exact minimum exactly when it reaches the rounded one.
- **Working days are a unit of their own.** Annual leave is thirty calendar days in one law and twenty-two working days in another. `Period.workingDay` counts the second, with the number of working days in the law's week, from one to seven: six where every day but Sundays and public holidays counts, five where only Monday to Friday do, so twenty-four days of the one and twenty of the other are both four weeks of leave. `Same` still never converts working days: two durations in working days mean the same when their counts are equal and so are the working days in their weeks. `Duration.weeks?` gives a duration in hours, calendar days, working days or weeks as a `Ratio` of weeks, for a query that compares leave across laws; which days of the week are working days stays the law's own, so working days never convert into calendar days.
- **A day the text does not qualify is a unit of its own.** Many texts count in days without saying which kind: a constitution may give the head of state fifteen days to promulgate a law, say calendar days where it means them elsewhere, and say nowhere how its periods of days are counted, while the default differs from one field of law to another. A cell that took calendar days would say more than the text does, and one that left the time undetermined would lose the figure that comparison across laws needs, so two readers of the same text would answer differently. `Period.unqualifiedDay` is a day as the text counts it. A day is `day` where the text says calendar days, such as "días naturales", "calendar days" or "jours calendaires", or a provision the cell cites gives the counting rule; `workingDay` likewise for working days; and `unqualifiedDay` otherwise. A cell does not choose the likely reading and adds no human blocker for the unit, since the unit says it, and its notes say which searches found no counting rule. The answer stays determined and says what the text says. `Same` compares such days by equality, so fifteen of them are never fifteen calendar days or fifteen working days, and `Duration.weeks?` gives none for them, since they never convert. The rule is for days that are counted: the unit of a duration, and so of a deadline or a bar built on one, where fifteen days come out differently as calendar days and as working days. A rate or a time rate per day counts nothing: a limit of 10 hours in a day, or a wage per day, is per one day, whichever day it is. Its `per` is `day`, or `workingDay` where the text says working days, and never `unqualifiedDay`, which would keep every daily rate from comparing with every other for no gain; the lint refuses it there. The length of a time rate is a duration, so 30 days of leave a year may be in days as the text counts them.
- **A schedule by date of birth has no overlapping rows.** A pension age that rises with the year of birth is a `Cohorts` schedule, and its proof, found by `decide +kernel`, keeps the rows in order of birth, each ending before the next starts. Overlapping rows would be a mistake that a lookup taking the first row covering a date resolves without saying so, the mistake that a cell's timeline and a rate schedule's bands are proved free of too. Each row gives its first and last dates of birth, and only the first row may leave out the first, as in "born before 1 January 1950", and only the last the last, so no cell writes a date the text does not give. A gap between rows is allowed, since a law can leave one, and `Cohorts.outcome` answers a date of birth in it with a gap blocker.
- **Shared lists for what cells must name alike.** Rights, matters and groups are Core enumerations, each ending in `other` with the text's own name and growing by proposal, so that two cells that mean the same right name it the same way. The rights start from those the international covenants protect from suspension, so a constitution that copies one can be read straight across, and add those constitutions most often let an emergency suspend. A text that names a kind of law, such as the laws that need a special majority, is read through to the matters it covers. A group is who the text names, not why: a condition such as the length of a prisoner's sentence, and any age, belong to the topic's answer.
- **The constitution as a matter says how much of it.** A text may send every amendment to the voters, or only a revision of the whole and changes that touch some parts, leaving other changes to a vote on request, and it may bar a decree from the constitution altogether. So `Matter.constitution` takes an `Extent`: `anyPart`, any change, whatever part it touches; `whole`, a revision of the whole at once, which a text sets apart from a change to a part; or `part`, a change that touches the part the text names, in its own words, such as "Part 1". A part is not read through to the matters it deals with, since the rule is about changing those provisions, not every law on their matters. Two parts are the same when the text names them alike.
- **Who the actors are.** `Actor` names a single `minister` without a portfolio: the citation says which, and a comparison of who may instruct a prosecutor or appoint a judge turns on the minister being one person of the executive, not on the portfolio's name in each language. `regions` stands for the tier below acting through its own bodies, as in a federation's ratification of an amendment, and `electoralCollege` for a body that meets only to elect. A group of members, such as fifty deputies, is not an actor but a `Mover`: a body and a count. `person` is anyone acting for themselves: one who brings their own case to a court, or a candidate who puts forward their own name, as where a candidate may nominate themselves or be nominated by voters; anyone else who nominates a candidate acts for them, and voters who do are `members` of the `electorate`. A `Nomination` that lets only the candidate put the name forward is `application`, so that answer has one spelling, and `person` is written among other movers: a proof in `only`, found by `simp` as the proof that its list is not empty is, refuses `[.actor .person]`.
- **Coverage has an optional end.** `Cell.covers` is an `InForce` and so may have a stop. The `cell.toml` contract has only `covers_from`, so until it gains an end date, a cell's `covers` has none.
- **Tiers below by id.** An interaction record whose `lower` is `"*"` reaches every jurisdiction whose id continues the upper tier's with `/` or `-`: `ZZ/harbour` under `ZZ`, `US-WA` under `US`. Membership of a union is not read from ids, so a union's records name each member.
- **An exclusive record names the tier that legislates.** Every record keeps the higher tier in `upper`, and `exclusive` says that only the lower tier it names may legislate on the topic, or every tier below the higher one when `lower` is `"*"`, as where a constitution leaves a matter to the states alone. A higher tier that alone may legislate on a topic leaves no rule to the tiers below, so its record is `displaces`.
- **A rule left to every tier below.** A federation that leaves the age of majority to its states delegates it to no one tier, so `Target` has a third case, `below`: every jurisdiction below this one by id, each setting the rule for itself. It is read as interaction records read ids, and `Target.reaches` says which jurisdictions a delegated answer's target is: from `ZZ`, `.below` reaches `ZZ/harbour`. Two answers delegated to `below` mean the same.
- **A body a rule is left to is an actor.** `Target.body` takes Core's `Actor`, so that a delegated answer names a body as the appointment and powers topics do: a nomination left to Zedland's Assembly is delegated to `.legislature`, the actor its votes name, and a threshold left to its Electoral Commission to `.electionBody`. A body the list does not name is `.other`, or `.independentBody` for a body independent of the others, with the name the text gives it, as for an agricultural wages board. Core 0.9 took the body's name as a string, which lined up with no actor. `Actor` now comes before `Outcome`, so an actor's instances of `HasBlockers` and `Same` are in `Gaps` and `Same`.

## The axiom audit

`owl-audit` is the program in `OWL/Audit/` that reads the compiled package as data. Its first command is the axiom audit, which CI runs after the build, in the `build` job and on each replayed commit, in the build image with no network:

```sh
lake build --wfail
lake exe owl-audit axioms
```

- **It finds the modules itself.** Every `.lean` file under `OWL/` is a module, named by its path. Nothing committed lists topics, cells or queries, so a pull request that adds a cell changes only the cell's folder.
- **It refuses a module the build left out.** A module under `OWL/` with no compiled file under `.lake/build/lib/lean/` is reported, and the audit stops there. `lake exe` builds the libraries the program reads before it runs, as the `needs` of the executable in `lakefile.toml`.
- **It checks every declaration by its module.** It loads the compiled environment of every module except the audit's own (`OWL.Audit`) and checks every declaration those modules define, whatever its name: a private declaration, one outside the `OWL` namespace and one Lean generates are all checked. Each must rest on `propext`, `Classical.choice` and `Quot.sound` only.
- **It collects axioms from the declarations themselves.** It follows what each declaration's type and value mention, as Lean's own collector does, but does not read the lists of axioms that Lean stores in compiled files. Declarations that mention each other are grouped first, so each gets the axioms of its whole group.
- **It prints what it finds.** The axioms of every theorem with a doc comment, then the totals; each finding names the declaration, its module and the axioms not allowed. The exit status is 0 when nothing is found and 1 otherwise; 2 means the command was not understood.

The lint and the data export will be commands of the same program.

## Names that tools depend on

### The lint

The lint reads cells as syntax, without running them. It relies on these forms, which the module comments state:

- A cell's files are `Local.lean`, `Encoding.lean` and `Cases.lean` in `OWL/World/<jurisdiction>/Cells/<Topic>/`, where `<Topic>` is the topic id in upper camel case, split at dots and hyphens: `gov.head-of-state.term-limit` is `GovHeadOfStateTermLimit`. A child jurisdiction's folder is its slug in upper camel case, under its parent's: `ZZ/harbour` is `OWL/World/ZZ/Harbour/`.
- `Encoding.lean` defines `cell : Cell <topic>`, naming the topic by its full name, such as `OWL.Topics.Labor.MinimumWage.V1.topic`, as a literal structure instance whose `jurisdiction`, `covers` and `needs` match `cell.toml`.
- Citations are literal `Cite` instances with five string literals, inline or as a definition of their own. A long quote may continue on the next line with a backslash, as Lean string literals allow, so the lint reads string literals as Lean does.
- Amounts are literal `Money`, `Rate`, `Ratio`, `Duration` and `VoteThreshold` instances with numerals, and dates are literal `Date` instances with numerals.
- The target of a delegated outcome is a literal constructor application: `.tier` with a string literal, `.body` with an actor written out, such as `.body .legislature` or `.body (.other "Agricultural Wages Board")`, or `.below`.
- Counts and sizes are literal constructor applications with numerals or a literal threshold, such as `.number 500000`, `.share { share := { num := 1, den := 10 }, base := .allMembers, bound := .atLeast }` and `.between 300 400`.
- A tenure is a literal `Tenure` instance whose term is a literal duration and whose retirement is a literal age, such as `{ term := some { count := 9, unit := .year }, limit := .total 1 }`, and a limit is a literal constructor application with a numeral, such as `.total 2`.
- An appointment is a literal `Appointment` instance whose fields are outcomes of literal nominations, steps, tenures and removals, such as `nominate := .determined (.only [.actor .judicialCouncil]) [a12]`, and a route is a literal `Route` instance whose `seats` is an outcome of a literal size, such as `seats := .determined (.exactly 5) [a51]`.
- A selection is a literal constructor application of `Selection` with its actor written out, such as `.direct` or `.indirect .electoralCollege`.
- An `Among` is a literal constructor application of `only` or `allBut` with a literal list, such as `.allBut [.tax, .budget]`.
- An open list is a literal `OpenList` instance whose `named` is a literal list and whose `rest` is a literal outcome, such as `{ named := [.actor .courts], rest := .undetermined [.gap "…"] }`.
- A right, a matter and a group are constructors of `Right`, `Matter` and `Group`, written out, with a string literal for the name of `other` and of a constitution's `part`, such as `.constitution (.part "Part 1")`.
- A step is a literal constructor application of `Step`, with actors written out, thresholds and counts literal or named, and periods as literal durations, such as `.vote .legislature [twoThirdsOfAllMembers]` or `.initiative [.actor .cabinet, .members .electorate (.number 500000)]`. A mover is `.actor` with an actor, or `.members` with a body and a count.
- A schedule is a literal `Schedule` instance whose `bands` are literal `Band` instances, each with a literal amount and a literal ratio.
- A rounding is a literal `Rounding` instance with a numeral for `step`, such as `{ step := 1, mode := .up }`.
- Time rates are literal `TimeRate` instances whose `amount` is a literal `Duration`, such as `{ amount := { count := 40, unit := .hour }, per := .week }`.
- A period is a constructor of `Period`, written out, with a numeral for the working days in a week, such as `.year` or `.workingDay 6`.
- Ages are literal `Age` instances with numerals, such as `{ years := 66, months := 4 }`; `months` is left out for whole years. A schedule by date of birth is a literal `Cohorts` instance whose `rows` are literal `Cohort` instances, each with literal dates for `bornFrom` and `bornUntil` where it has them, a literal age and citations written out or named.
- A need is a literal `Need` instance, as `OWL.Core.Need` says; one that asks about facts of its own gives `facts` as a literal instance of the needed topic's `Facts`.
- Branches, exceptions and precedence entries are literal instances with string literals for names and summaries; a branch's searches are string literals, written out or named once with `abbrev`; `applies` and `outcome` are `fun` expressions.
- A narrowed answer's `conditions` matches every kind with an arm of its own, never a wildcard.
- Proofs in a cell are `decide` or `decide +kernel`; `native_decide`, `sorry` and new axioms never appear.
- `Listed` instances and `instance` declarations belong in topic modules, not in cells.

### The export

The export runs the compiled definitions and reads values. It relies on:

- `Topic`: `id`, `version`, `title`, `question`, `silence`, `Facts`, `standard`, `Answer`.
- `Cell`: `jurisdiction`, `covers`, `needs`, `Local`, `fromStandard`, `versions`; `Cell.id`, `Cell.version?`, `Cell.fire`, `Cell.answer` and `Cell.standard`, which gives the branch that fired and the outcome.
- `Rule`: `inForce`, `general`, `exceptions`, `precedence`, `Rule.branches`; `Branch`: `name`, `summary`, `basis`, `searched`; `Precedence`: `prevails`, `over`, `basis`.
- The constructors and field names of `Outcome`, `Blocker`, `Unwritten`, `Target`, `Effect` and `Accounted`, which become the `case` values and keys of the cell contract, and the fields of `Cite`, whose `source` is written as `jurisdiction`. A target body is written with the key `actor`, its actor as the cell contract writes any actor, such as `{"case": "body", "actor": {"case": "legislature"}}` or `{"case": "body", "actor": {"case": "other", "name": "Agricultural Wages Board"}}`, and a target of every tier below is written `{"case": "below"}`.
- The constructors of `Actor`, whose kebab-case names are the `case` values of an actor in the cell contract, such as `chief-prosecutor` and `independent-body`, and in the same way those of `Right`, `Matter` and `Group`, such as `habeas-corpus`, `under-guardianship` and `other` with its `name`. A matter `constitution` has its `extent`, one of `any-part`, `whole`, and `part` with its `name`.
- `blockersOf`, `gapsOf`, `isPartial` and `humanPoints` for flags and human points; `Same.same` for grouping equal answers.
- `Listed.all` and `Narrowed.accounted` for a checklist, in order.
- `Interaction`: `topic`, `upper`, `lower`, `mode`, `basis`, `inForce`; `Interaction.governs`, `Mode.allows`.
- `Need.cell` and `Need.fact`, which is `cell:` and the cell id; `Need.facts`, the facts a need asks about, a value of the needed topic's `Facts`; `Placed` and `Need.fill` to compose cells.
- Core's newer types, which the export writes by the cell contract's general rule, with no code of their own: `Age` (`years`, `months`), `Cohorts` (`rows`), `Cohort` (`born_from`, `born_until`, `age`, `basis`), `TimeRate` (`amount`, `per`), `Rounding` (`step`, `mode`, one of `down`, `up` and `nearest`), `Band` (`above`, `rate`), `Schedule` (`bands`, `marginal`), `Count` (`number` with `n`, or `share` with `threshold`), `Size` (`exactly`, `at-least` and `at-most` with `n`, or `between` with `least` and `most`), `Limit` (`unlimited`, or `total` and `consecutive` with `terms`), `Tenure` (`term`, `retirement`, `limit`, `ends_with`), `Nomination` (`only` with `movers`, `application` or `anyone`), `Among` (`only` and `all-but` with `items`), `OpenList` (`named`, `rest`), `Removal` (`at-will` and `for-cause` with `steps`), `Appointment` (`nominate`, `appoint`, `confirm`, `term`, `remove`), `Route` (`seats`, `appointment`) and `Selection` (`direct`, `indirect` with `body`, `appointed` with `actor`, `hereditary`, or `ex-officio` with `office`). A vote base of `validVotes` is written `valid-votes`. A period has a constructor with fields, so it is a variant, written `{"case": "hour"}`, a working day with its week, `{"case": "working-day", "per_week": 6}`, and a day as the text counts it, `{"case": "unqualified-day"}`, in a rate's `per`, a duration's `unit` and a time rate's `per` alike.
- The constructors and fields of `Step` and `Mover`: `initiative` (`movers`), `vote` (`body`, `pass`, `quorum`), `elect` (`body`), `decision`, `consultation`, `examination` and `lot` (`actor`), `wait` (`period`), `deadline` (`period`, `lapse`) and `general-election`; `actor` (`actor`) and `members` (`body`, `count`); and the constructors of `Lapse`: `fails`, `proceeds` and `unstated`.

### CI

- `lake exe owl-audit axioms`, run from the package root after `lake build`, and its exit status. `tools/ci/checks.py` runs it on each replayed commit whose `lakefile.toml` declares an executable named `owl-audit`.

### The `owl` command

`owl` reads files and does not run Lean. It relies on:

- `cell.toml`: `id`, `topic`, `topic_version`, `covers_from` and `needs`. Its `covers_from` is the cell's `covers.start`, and its `needs` are the `Need.fact` of each need in the cell's `needs`, in the same order.
- The folder rules above, to match a cell to its topic and jurisdiction.

## The first topics

All 43 launch topics are defined, on Core 0.10, in `OWL/Topics/`, one folder per topic and one module per version. Each module's comment gives the question, the standard facts, the answer, what silence means, the checklist where there is one, and what the version leaves out. The five below came first, on Core v0: each needs a different shape of answer, so together they exercised all of Core before the other 38 were written.

| Topic | Answer | What it tests in Core |
| --- | --- | --- |
| `labor.minimum-wage` | A `Rate`: an amount with its period | Money in the law's own unit, dated versions, delegation to a body, tiers and facts taken from another cell |
| `gov.parties.pluralism` | A `Narrowed` answer: a headline, a checklist of seven kinds and the effective answer | `Listed` checklists and narrowing conditions |
| `gov.head-of-state.term-limit` | Two outcomes: the term as a `Duration` and the limit on terms, as Core's `Limit` | Fields as outcomes, durations compared by meaning, not applicable for an office held for life |
| `gov.constitution.amendment` | The steps an amendment must pass, as Core's `Step`s: votes with their thresholds, decisions, waits and general elections | Thresholds with a base and a bound, procedures in several steps |
| `gov.office.eligibility-age` | Three outcomes, an `Age` per office | Not applicable for an office that does not exist |

Decisions in the topics:

- **Pluralism has four headline values.** The plan names three: several parties, one named as leading, or none. A law that allows only one named party is neither of the last two, so `single` is a fourth value.
- **An amendment's steps are Core's.** The amendment topic answers with Core's `Step`, which every procedure topic shares. What was the assent of an actor is now an actor's `decision`, and a general election between two votes is a `generalElection`, apart from the `elect` step by which voters or a body choose a holder.
- **Who may propose an amendment is left out** of version 1 of the amendment topic.
- **Ages are `Age` values.** Every topic that asks for an age answers with Core's `Age`, the eligibility-age topic included, so an age in whole years and one with months compare alike.

## Core for the other 38 topics

Before the types above were fixed, each of the other 38 launch topics was sketched against them, so that one Core serves all 43. The table gives the Core types each answer is sketched on; the topic's own module decides when it is written.

| Topic | Core types its answer is sketched on |
| --- | --- |
| `gov.legislature.structure` | `Size` for each chamber's seats, `Tenure` for its term; an upper chamber that does not exist is not applicable |
| `gov.head-of-state.selection` | `Selection` as the headline, with a checklist for bodies that vet or nominate candidates; `Mover` and `Count` for sponsors |
| `gov.legislature.selection` | `Selection` and a number of seats, per chamber |
| `gov.emergency-powers` | `Step` to declare, approve and renew, `Duration` for the longest an emergency may last, `Right` for the rights it cannot suspend |
| `gov.judiciary.apex-court` | `Size` for the bench, a `Route` with its `Appointment` for each way judges are chosen |
| `gov.head-of-state.removal` | `Step`, with `Mover` and `Count` for who may start a removal |
| `gov.legislature.dissolution` | `Step` for who dissolves and on whose proposal, `Duration` for periods in which no dissolution is allowed |
| `gov.elections.electoral-system` | A formula of the topic's own, and a `VoteThreshold` on the valid votes or the votes cast for the entry threshold |
| `gov.state-religion` | Yes-or-no outcomes, the religion as the text names it, `Actor` for offices that require a belief |
| `gov.legislature.gender-quota` | `Ratio` for the share of candidates or seats |
| `gov.judiciary.judge-selection` | `Appointment`, with open application and the `examination` step |
| `gov.prosecution.chief` | `Appointment`, with `Tenure.endsWith`, and `Actor` for who may instruct |
| `gov.elections.management-body` | `Size`, and a `Route` with its `Appointment` for each way members are chosen, the `lot` step among them |
| `gov.oversight.supreme-audit` | `Appointment`, and `Actor` for the reporting line |
| `gov.oversight.ombudsman` | `Appointment`; "no rule" where no law sets up the office |
| `gov.powers.judicial-review` | `Actor` for the court, `Mover` for who may bring a challenge, `person` and `courts` among them |
| `gov.powers.veto` | `Step` for the override, `Duration` for the time limit |
| `gov.powers.confidence` | `Step`, with `Mover` and `Count` for who may move the motion |
| `gov.powers.decree` | `Matter` for the subjects allowed or excluded, `Duration`, `Step` for ratification |
| `gov.powers.incompatibility` | `Actor` for offices that may not be held together |
| `civic.voting-age`, `civic.age-of-criminal-responsibility` | `Age` |
| `civic.age-of-majority` | `Age`, delegated to `.below` where the tiers below set it |
| `civic.direct-democracy` | `Count` for signatures, `Matter` for subjects excluded and for changes that must go to a referendum, `Step` with a `quorum` for turnout |
| `civic.compulsory-voting` | A yes-or-no outcome, `Money` for a fine, `Group` and `Age` for exemptions |
| `civic.voting-exclusions` | `Group` |
| `civic.citizenship.by-birth`, `civic.citizenship.dual` | Enumerations and yes-or-no outcomes of the topics' own, with exceptions by nationality |
| `civic.citizenship.naturalisation` | `Duration` of residence |
| `civic.conscription` | `Duration` of service, `Age`, `Group` for exemptions |
| `civic.candidacy.independent` | `Count` for signatures and `Money` for a deposit, per office as an `Actor` |
| `labor.annual-leave` | `Duration` in calendar days or working days |
| `labor.working-hours` | `TimeRate` for standard hours and the overtime threshold |
| `labor.parental-leave` | `Duration` per parent, `Ratio` for the share of pay |
| `labor.pension-age` | `Age`, and `Cohorts` for a schedule by date of birth |
| `mobility.digital-nomad-visa` | `Money` or `Rate` for an income threshold, scaled from the minimum wage by `Rate.scale` and a need with `facts` of its own |
| `tax.vat-standard-rate` | `Ratio` |
| `tax.corporate-income-rate` | `Ratio`, or a `Schedule` of bands |

Left out of Core for now:

- **Calendar tables**, with the first jurisdiction whose laws are dated in another calendar.
- **A blocker for a part not shown.** When an undetermined part meets a not applicable, "no rule" or delegated part, the combination shows only the first; a blocker that records the other would need a change to the cell contract. None of the 38 topics needs it to be written honestly: each keeps its parts in outcomes of their own, as `Appointment` does, so a part with no rule stands beside an undetermined one instead of being combined with it.
- **Thresholds that fall from ballot to ballot**, as where a legislature needs two thirds of its members in the first three ballots and three fifths after, are not a step of their own. A vote has one list of thresholds, so a cell writes the first ballots' in its general branch and the later ones as an exception on a local fact that says which ballot it is.

## The government topics

The `gov.*` topics beyond the first five are defined on the Core above, each in its own module under `OWL/Topics/Gov/`, with a Zedland cell and, where a city's answer shows something the national one cannot, a Harbour City cell. Each module's comment gives the question, the standard facts, the answer, what silence means, the checklist where there is one, the four kinds of state the definition was tested against (a presidential republic, a parliamentary monarchy, a one-party state and a federation), and what version 1 leaves out.

| Topic | Answer |
| --- | --- |
| `gov.judiciary.apex-court` | `routes`, an outcome of a list of `Route`s, compared as a set |
| `gov.judiciary.judge-selection` | Core's `Appointment` |
| `gov.prosecution.chief` | An `Appointment`, and the actors who may instruct the chief prosecutor in a case and in general |
| `gov.elections.management-body` | The actor that runs the elections, and the routes of its members |
| `gov.oversight.supreme-audit` | An `Appointment` for the head of the body, and the actors it reports to |
| `gov.oversight.ombudsman` | Core's `Appointment`, and "no rule" where no law sets up the office |
| `gov.head-of-state.removal` | `ways`, an outcome of a list of Core's `Removal`s, compared as a set |
| `gov.legislature.dissolution` | The ways to dissolve the chamber, each a ground and its steps, and the periods and conditions that bar a dissolution, each compared as a set |
| `gov.emergency-powers` | The steps that declare and approve an emergency, the length of one declaration, the steps that renew it, the longest it may last, and the rights it may suspend |
| `gov.powers.judicial-review` | The courts that review laws, with what their rulings do, and who may bring a law before them before and after it is in force |
| `gov.powers.veto` | The kinds of veto, the steps that override one, and the time to promulgate |
| `gov.powers.confidence` | The steps that adopt a motion of no confidence, and what follows |
| `gov.powers.decree` | The steps that make a decree, the matters it may deal with, and the steps that approve it |
| `gov.powers.incompatibility` | Whether three pairs of offices may be held together, an outcome for each |
| `gov.legislature.structure` | The lower or only chamber and, as an outcome, the upper chamber, each with its seats as a `Size` and its members' term as a `Tenure` |
| `gov.legislature.selection` | For each chamber, its seats by how they are filled, each a number of seats and a `Selection`, compared as a set |
| `gov.head-of-state.selection` | How the holder is chosen, as a `Selection`, who may put a candidate forward, as a `Nomination`, and the bodies that must approve the candidates, compared as a set |
| `gov.elections.electoral-system` | The parts of the lower or only chamber elected one way, each with its seats, formula, district magnitude and threshold, compared as a set |
| `gov.state-religion` | The official religion as the text names it, or `none`, and the offices whose holder must profess a belief, compared as a set |
| `gov.legislature.gender-quota` | The quotas a list of candidates must meet, each a share of the list or a placement in so many places, and the seats reserved for women |

Decisions in these topics:

- **The apex court is the court that reviews laws.** Where a constitutional court sits apart from the highest ordinary court, the topic asks about the constitutional court, and otherwise about the highest court. A seat filled directly as the court's president, as a chief justice nominated to that seat, is a route of its own; a president chosen from among the judges is left out.
- **A judge's term, for a law that refers to it.** A law may give another office the term of a judge of the apex court, as Zedland's gives its Prosecutor General. The apex-court topic gives `Answer.tenure`, the term that every route gives, so a cell takes it with `Outcome.bind` and writes no list operation of its own; where the routes give different terms, the referring law does not say which it means, and the answer is a gap.
- **The standard judge is a judge of first instance.** Judge selection asks about the post most judges hold first: a permanent post in the ordinary courts of first instance. A cell gives judges of other courts as exceptions on facts of its own.
- **Instructions to a prosecutor are two lists of actors.** Who may instruct the chief prosecutor in a particular case and who may give general instructions are asked apart, since laws that allow the second often forbid the first. An empty list says that the text forbids it, and silence is "no rule".
- **An election body's members come by routes, as a court's judges do.** A member drawn by lot is put forward by no one, so that route's nomination is not applicable. Where a ministry runs the elections, the routes are not applicable, since no body is set up for them.
- **An office that does not exist is "no rule".** Where no law sets up an ombudsman, or a public audit body, nothing stands in its place for a "not applicable" answer to cite, so the answer is "no rule", resting on the searches made.
- **A procedure is Core's steps, and a way says whether it needs a cause.** Removing the head of state answers with Core's `Removal`, as an appointment's removal does; a declaration by another body that the holder cannot serve counts, since it ends the holder's time against the holder's will. Dissolving a chamber has a way of its own, a ground and its steps, since a chamber is not a holder, and the chamber's own vote to dissolve itself is one of the ways.
- **"Only these" or "all but these".** The rights an emergency may suspend and the matters a decree may deal with are each `only` a list or `allBut` a list of Core's `Right` or `Matter`, since constitutions write them both ways. Both are Core's `Among`, so that the two topics, and any later one, write and export the shape alike. The topics first declared a type each, `Rights` and `Matters`; they moved onto `Among` at version 1, since no cell outside this repository implemented them. `only` and `allBut` are never the same, even where a list names everything, and two of one kind mean the same when their lists hold the same items in any order.
- **A list taken from a text the mirror lacks is a gap.** Zedland's constitution keeps from suspension the rights an international covenant protects from derogation, and leaves to an act it names who may challenge a law beside the two movers it names. Neither text is in the mirror, and a cell cites only what the mirror holds, so the rights are undetermined with a `gap`, and who may challenge a law is an `OpenList`: the two movers, citing the constitution, and a `gap` for the others. The other parts of each answer stand. The judicial-review topic took `OpenList` at version 1, since no cell outside this repository implemented it.
- **No limit is written as no limit.** As the term-limit topic answers a written term with nothing on serving again as unlimited, an emergency whose renewal the text allows with no limit lasts `none` at the longest, citing the renewal, and a decree power with nothing on approval needs an empty list of steps, citing the power.
- **A state of emergency is a local fact for a decree.** The decree topic asks about ordinary times; a cell gives what changes during an emergency as an exception on a fact of its own, as Zedland's does for the budget.
- **Incompatible offices are three pairs, each an outcome.** The topic asks about pairs that every system settles somewhere: a member of the government in the legislature, a judge in the legislature and a judge in the government. It asks pair by pair, not for a list of the offices that may not be held together as first sketched, so that silence or an open standard on one pair does not hide the others. A text that bars only the offices incompatible with an open standard leaves each pair to a person, with a `human` blocker, and silence is "no rule".
- **The condition for a power is left out.** Version 1 of the removal, emergency and decree topics records who acts and in what order, not the cause or the condition, such as a grave breach or urgency, which is a person's judgment in each case.
- **A chamber is lower or upper.** A legislature of one chamber answers with its lower chamber and an upper chamber that is not applicable, citing the text that says so, so that one chamber and two answer in the same shape. The structure and selection topics share the split.
- **Nomination and vetting are outcomes, not a checklist.** The head-of-state topic was sketched with a checklist for the bodies that nominate or vet candidates. They limit who may stand, not how the holder is chosen, so they would narrow nothing in the headline; the topic asks them as outcomes of their own. A body that must accept every nomination that meets the conditions vets no one, so its check is not vetting, and the list is empty, citing the text that binds it.
- **A rule left to an act not yet made is delegated.** Zedland's constitution leaves the nomination of candidates for President to an act of the Assembly, and none was in force until 2005. Until then the answer is delegated to the Assembly, citing the article: the text says who makes the rule, so it is neither a gap nor "no rule".
- **A threshold that a body fixes is delegated, and its bounds are left out.** Where an electoral body fixes the threshold before each election, within bounds the law sets, the threshold is delegated to the body, citing the provision with the bounds. Version 1 of the electoral-system topic records a threshold only as a share, so the bounds are not part of the answer.
- **An aim is not a quota.** A text saying that the legislature should reflect a balance of women and men, with no share or number, sets no quota, and the answer rests on the searches. A placement quota says how its places are taken, every run of consecutive places or each block counted from the top of the list, since laws write both and the two differ for the same list.
- **A religion is named as the text names it.** The official religion and the belief a test for office requires are strings, not a Core enumeration, so two cells compare them only by their words. Whether there is an official religion, and which offices require a belief, compare across cells as they stand.
