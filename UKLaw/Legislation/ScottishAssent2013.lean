import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.Legislation.ScottishAssent2013

open Std.Time

/-- Audit policy for the two reviewed Acts. The XML preliminary and the
    original print are two presentations of the statute. The Parliament
    supplies the separate bill history. Preserve the metadata discrepancy. -/
inductive Metadata where
  | absent | matches | conflicts (declared : PlainDate)
deriving DecidableEq, Repr

def reconcile (preliminary printed parliament : PlainDate) (declared : Option PlainDate) :
    Option (PlainDate × Metadata) :=
  if preliminary = printed ∧ printed = parliament then
    some (printed, match declared with
      | none => .absent
      | some day => if day = printed then .matches else .conflicts day)
  else none

theorem conflictingSourcesStopReview (a b c : PlainDate) (d : Option PlainDate)
    (h : a ≠ b ∨ b ≠ c) : reconcile a b c d = none := by
  rcases h with h | h <;> simp [reconcile, h]

/-- Freedom of Information (Amendment) (Scotland) Act 2013 s.7 and
    S.S.I. 2013/136 art.2. Only give a date for one of the eight sections. -/
def foiStart (assent appointment : PlainDate) (sectionNumber : Nat) : Option PlainDate :=
  match sectionNumber with
  | 6 | 7 | 8 => some (assent.addDays 1)
  | 1 | 2 | 3 | 4 | 5 => some appointment
  | _ => none

/-- Article 3. Test only the saving for a section 65 offence. Where a
    continuing offence straddles the change, no position is inferred on
    how the offence is to be characterised. -/
def savedEarlierOffence (appointment first last : PlainDate) : Finding :=
  if compare first last == .gt then .unverified
  else if compare last appointment == .lt then .established
  else if compare first appointment != .lt then .ruledOut
  else .unverified

theorem earlierOffenceSaved (day first last : PlainDate)
    (chronological : compare first last ≠ .gt) (earlier : compare last day = .lt) :
    savedEarlierOffence day first last = .established := by
  simp [savedEarlierOffence, chronological, earlier]

/-- Original s.5 insertion of s.65A(1)–(2) into the 2002 Act. Accept the
    prosecutor's knowledge date and the legal commencement of proceedings
    as facts. Test only proceedings on or after knowledge. An unresolved
    leap-day anniversary is left open. -/
def proceedingsWindow (appointment first last knowledge proceedings : PlainDate) : Finding :=
  if savedEarlierOffence appointment first last != .ruledOut then .unverified
  else if compare proceedings knowledge == .lt || compare proceedings last == .lt then .unverified
  else if compare proceedings (Interpretation.Periods.lastDayBeginningWith knowledge 6) == .gt
    then .ruledOut
  else
    let anniversary := last.addMonthsClip 36
    if anniversary.day != last.day then .unverified
    else if compare proceedings anniversary == .gt then .ruledOut else .established

theorem savedOffenceCannotUseNewTimeLimit (appointment first last knowledge proceedings : PlainDate)
    (h : savedEarlierOffence appointment first last = .established) :
    proceedingsWindow appointment first last knowledge proceedings = .unverified := by
  simp [proceedingsWindow, h]

/-- Franchise Act ss.13–14. Distinguish the first day for applications
    from the start of the Act. Leave the exact instant of expiry open. -/
inductive ApplicationStage where
  | beforeStart | tooEarly | withinDates | cessationDay | expired
deriving DecidableEq, Repr

def applicationStage (assent opens cessation day : PlainDate) : ApplicationStage :=
  if compare day (assent.addDays 1) == .lt then .beforeStart
  else if compare day opens == .lt then .tooEarly
  else match compare day cessation with
    | .lt => .withinDates
    | .eq => .cessationDay
    | .gt => .expired

/-- Section 5(4). The supplied day is respectively the actual application
    date, the date treated as made under s.10A(2), or the declaration date. -/
inductive Basis where
  | ordinary | treatedAsMade | localConnection | service
deriving DecidableEq, Repr

def relevantDay (basis : Basis) (made : PlainDate) (treated declared : Option PlainDate) :
    Option PlainDate :=
  match basis with
  | .ordinary => some made
  | .treatedAsMade => treated
  | .localConnection | .service => declared

/-- Section 5(1) for a qualifying referendum. The registration facts must
    concern the same area on the relevant day. Passing this test alone
    neither makes an application timely nor confers a right to vote. -/
def registrationConditions (relevant : Option PlainDate) (attainsSixteen : PlainDate)
    (poll : Option PlainDate) (absentFromLocalRoll otherwiseQualified : Finding) : Finding :=
  match relevant with
  | none => .unverified
  | some day =>
    let age : Finding := if compare attainsSixteen day != .gt then .established
      else match poll with
      | none => .unverified
      | some date => if compare attainsSixteen date == .gt then .ruledOut else .established
    (absentFromLocalRoll.and otherwiseQualified).and age

theorem alreadyOnRollCannotQualify (day birthday : PlainDate)
    (poll : Option PlainDate) (other : Finding) :
    registrationConditions (some day) birthday poll .ruledOut other = .ruledOut := by
  simp [registrationConditions, Finding.and]

theorem missingDeclarationStaysOpen (made birthday : PlainDate) (treated poll : Option PlainDate)
    (absent eligible : Finding) :
    registrationConditions (relevantDay .service made treated none)
      birthday poll absent eligible = .unverified := rfl

end UKLaw.Legislation.ScottishAssent2013
