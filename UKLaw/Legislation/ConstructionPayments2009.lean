import UKLaw.Legislation.LateTiming2009

/-! Payment notices and the notified sum. Housing Grants, Construction
    and Regeneration Act 1996 ss.110–111, as amended by 2009 c.20.
    All sums in one currency, in nonnegative minor units. No valuation
    of work or final account is inferred from a notice. -/
namespace UKLaw.Legislation.ConstructionPayments2009
open Std.Time UKLaw.Legislation.LateTiming2009

/-- 110(1A)–(1D) only. A negative answer leaves the rest of the
    adequate mechanism test and the distinct pay-when-paid rule open. -/
structure Mechanism where
  conditionalOnOtherPerformanceOrDecision : Finding
  obligationIsToPay : Finding
  operationsByThirdParty : Finding
  obligationIsThatPartysWork : Finding
  dueDateSetByNoticeToPayee : Finding
deriving Repr, DecidableEq

def failsMechanism (m : Mechanism) : Finding :=
  m.dueDateSetByNoticeToPayee.or
    ((m.conditionalOnOtherPerformanceOrDecision.and m.obligationIsToPay.not).and
      (m.operationsByThirdParty.and m.obligationIsThatPartysWork).not)

/-- s.116. Each day is classified using the holiday rules in the
    applicable jurisdiction, including Christmas Day and Good Friday.
    Unclassified dates and an insufficient search budget return none. -/
abbrev Excluded := PlainDate → Finding

def advance (excluded : Excluded) (forward : Bool) (start : PlainDate)
    (days : Nat) (budget : Nat) : Option PlainDate :=
  if days == 0 then some start else
    match budget with
    | 0 => none
    | n + 1 =>
      let next := if forward then start.addDays 1 else start.addDays (-1)
      match excluded next with
      | .established => advance excluded forward next days n
      | .ruledOut => advance excluded forward next (days - 1) n
      | .unverified => none

def notLater (a b : PlainDate) : Bool := compare a b != .gt

/-- s.110A(1),(5). A contract may require a notice earlier than the fifth day. -/
def noticePeriodOK (excluded : Excluded) (due required : PlainDate) : Finding :=
  match advance excluded true due 5 31 with
  | none => .unverified
  | some last => if notLater required last then .established else .ruledOut

inductive Route
  | payer | specifiedPerson | payee
deriving DecidableEq, Repr

structure Notice where
  atTime : CivilInstant
  stated : Option Nat
  basis : Finding
  correctSenderAndRecipient : Finding
  appropriateValuationAndDate : Finding
  otherwiseCompliant : Finding
deriving DecidableEq, Repr

/-- For a specified person's s.110A notice, either that person's or
    the payer's view of the sum due can meet this condition. A pay-less
    notice uses the payer's view at service. -/
def Notice.contents (n : Notice) : Finding :=
  if n.stated.isNone then .ruledOut else
  n.basis.and (n.correctSenderAndRecipient.and (n.appropriateValuationAndDate.and n.otherwiseCompliant))

def Notice.inTime (n : Notice) (day : PlainDate) : Finding :=
  if notLater n.atTime.day day then n.contents else .ruledOut

inductive Source
  | payerSide | payeeSide | earlierApplication | defaultNotice
deriving DecidableEq, Repr

structure Notified where
  source : Source
  atTime : CivilInstant
  amount : Nat
  finalDay : PlainDate
deriving DecidableEq, Repr

inductive Result
  | outsideTime | schemeRequired | unresolved | noNotice
  | notified (n : Notified)
deriving DecidableEq, Repr

structure Account where
  scope : Option ConstructionScope
  entered : Option PlainDate
  route : Route
  due : PlainDate
  required : PlainDate
  finalDay : PlainDate
  correctNoticeTerms : Finding
  contractualNotice : Option Notice
  /-- s.110B(4) requires a contract permitting or requiring the earlier notification. -/
  applicationAllowed : Finding
  earlier : Option Notice
  replacement : Option Notice
deriving DecidableEq, Repr

def record (n : Notice) (src : Source) (finalDay : PlainDate) : Result :=
  match n.contents, n.stated with
  | .established, some amount => .notified ⟨src, n.atTime, amount, finalDay⟩
  | .ruledOut, _ => .noNotice
  | _, _ => .unresolved

/-- Number of countable days in (first, last]. A disputed excluded
    date in the postponement calculation is left unresolved. -/
def delay (excluded : Excluded) (first last : PlainDate) (budget : Nat) : Option Nat :=
  if first == last then some 0 else
    match budget with
    | 0 => none
    | n+1 =>
      let next := first.addDays 1
      if !notLater next last then none else
      match excluded next with
      | .unverified => none
      | .established => delay excluded next last n
      | .ruledOut => (delay excluded next last n).map Nat.succ

def replacementNotice (c : Account) (excluded : Excluded) : Result :=
  match c.replacement with
  | none => .noNotice
  | some n =>
    if notLater n.atTime.day c.required || n.contents == .ruledOut then .noNotice else
    match delay excluded c.required n.atTime.day 366 with
    | none => .unresolved
    | some days =>
      match advance excluded true c.finalDay days 400 with
      | none => .unresolved
      | some shifted => record n .defaultNotice shifted

/-- s.110B(4) has priority. The qualifying earlier application needs
    no further default notice. There is no positive delay in this route. -/
def afterFailure (c : Account) (excluded : Excluded) : Result :=
  if c.route == .payee then .noNotice else
  match c.earlier with
  | none => replacementNotice c excluded
  | some early =>
    if notLater c.required early.atTime.day then replacementNotice c excluded else
    match c.applicationAllowed.and early.contents with
    | .established => record early .earlierApplication c.finalDay
    | .ruledOut => replacementNotice c excluded
    | .unverified => .unresolved

/-- Assumes a qualifying payment and contract, with notice history settled.
    An absent notice means known absence. Disputed compliance is explicit.
    Relevant Scheme terms must be supplied separately on the Scheme branch. -/
def notifiedSum (c : Account) (excluded : Excluded) : Result :=
  match contractTimeTest c.scope 143 c.entered with
  | none => .unresolved
  | some false => .outsideTime
  | some true =>
    match c.correctNoticeTerms.and (noticePeriodOK excluded c.due c.required) with
    | .ruledOut => .schemeRequired
    | .unverified => .unresolved
    | .established =>
      match c.contractualNotice with
      | none => afterFailure c excluded
      | some n =>
        match n.inTime c.required with
        | .ruledOut => afterFailure c excluded
        | .unverified => .unresolved
        | .established =>
          record n (if c.route == .payee then .payeeSide else .payerSide) c.finalDay

/-- s.111(3)–(7). The period is the agreed one, or the applicable
    Scheme period if none is agreed. The order of service within a day
    can matter for a payee-side notice. -/
def payLessValid (notification : Notified) (notice : Notice)
    (period : Option Nat) (excluded : Excluded) : Finding :=
  let tooEarly := notification.source != .payerSide &&
    compare notice.atTime notification.atTime == .lt
  if tooEarly || notice.contents == .ruledOut then .ruledOut else
  match period.bind (fun n => advance excluded false notification.finalDay n 400) with
  | none => .unverified
  | some last => notice.inTime last

inductive Balance
  | noDutyUnder111_1 | unresolved
  | payable (sum : Nat) (byDay : PlainDate)
deriving Repr, DecidableEq

/-- The caller decides insolvency under s.113(2)–(5) and its timing
    against the prescribed period. These are distinct from a general
    credit risk. The returned balance excludes any already paid amount. -/
def balance (notification : Notified) (less : Option Notice) (period : Option Nat)
    (excluded : Excluded) (insolvencyTerm laterInsolvency : Finding) (paid : Nat) : Balance :=
  let original := Balance.payable (notification.amount - paid) notification.finalDay
  match insolvencyTerm.and laterInsolvency with
  | .established => .noDutyUnder111_1
  | .unverified => .unresolved
  | .ruledOut =>
    match less with
    | none => original
    | some n =>
      match payLessValid notification n period excluded, n.stated with
      | .established, some amount => .payable (amount - paid) notification.finalDay
      | .ruledOut, _ => original
      | _, _ => .unresolved

/-- s.111(8)–(9), assuming a valid referral and no intervening stay.
    The second comparator is the date apart from the relevant notice. -/
def adjudication (n : Notified) (validPayLessAmount : Option Nat) (decided : Nat)
    (decision apartFromNotice : PlainDate) (excluded : Excluded) : Option (Nat × PlainDate) := do
  if validPayLessAmount.isNone && n.source != .payerSide then return ← none
  let base := validPayLessAmount.getD n.amount
  if decided ≤ base then return ← none
  let seven ← advance excluded true decision 7 31
  return (decided - base, if notLater seven apartFromNotice then apartFromNotice else seven)

theorem noSecondDefault (c : Account) (e : Notice) (x : Excluded)
    (payer : c.route ≠ .payee) (earlier : c.earlier = some e)
    (timely : notLater c.required e.atTime.day = false)
    (valid : c.applicationAllowed.and e.contents = .established) :
    afterFailure c x = record e .earlierApplication c.finalDay := by
  simp [afterFailure, payer, earlier, timely, valid]

theorem noPaymentExceptionWithoutTerm (n : Notified) (p : Option Nat) (x : Excluded)
    (later : Finding) (paid : Nat) :
    balance n none p x .ruledOut later paid = .payable (n.amount - paid) n.finalDay := by rfl

theorem overpaymentDoesNotCreateRefund (n : Notified) (x : Excluded) (paid : Nat)
    (h : n.amount ≤ paid) :
    balance n none none x .ruledOut .unverified paid = .payable 0 n.finalDay := by
  rw [noPaymentExceptionWithoutTerm, Nat.sub_eq_zero_of_le h]

theorem noSeparatePaymentIfPayeeNoticeAlone (n : Notified) (amount : Nat) (d f : PlainDate)
    (x : Excluded) (h : n.source ≠ .payerSide) :
    adjudication n none amount d f x = none := by simp [adjudication, h]

end UKLaw.Legislation.ConstructionPayments2009
