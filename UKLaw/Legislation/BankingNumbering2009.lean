import UKLaw.Legislation.RegisterScotland2010

/-! Banking Act 2009 s.26. Keep the two printed (a)s in order. The
    fragment below treats the statutory predicates separately. It supplies
    neither a replacement label nor a connective for subsection (3). -/
namespace UKLaw.Legislation.BankingNumbering2009

open Std.Time UKLaw.Legislation.RegisterScotland2010

def firstPurpose : PlainDate := ⟨2009, 2, 17, by decide +kernel⟩
def generalStart : PlainDate := ⟨2009, 2, 21, by decide +kernel⟩
def regulatorChange : PlainDate := ⟨2013, 4, 1, by decide +kernel⟩
def additionalRoute : PlainDate := ⟨2015, 1, 1, by decide +kernel⟩
def reviewDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

/-- S.I. 2009/296 arts.2–3, Schedule para.1. Only the general appointment
    for sections 1–89. The early purpose cannot supply a whole start. -/
def wholeStart (sectionNo : Nat) (article : Nat) : Option PlainDate :=
  if 1 ≤ sectionNo ∧ sectionNo ≤ 89 ∧ article = 3 then some generalStart else none

theorem generalAppointment {n : Nat} (h : 1 ≤ n) (k : n ≤ 89) :
    wholeStart n 3 = some generalStart := by simp [wholeStart, h, k]

theorem limitedAppointment (n : Nat) : wholeStart n 2 = none := by simp [wholeStart]

/-- Art.2 is conditional on both a relevant power and a qualifying
    enabling purpose. It also delays the effect of secondary instruments
    and codes. No such purpose is inferred for s.26(3). -/
def earlyWindow (day : PlainDate) (relatedPower enablingPurpose : Finding) : Finding :=
  if compare day firstPurpose == .lt || compare day generalStart != .lt then .ruledOut
  else relatedPower.and enablingPurpose

theorem earlyIsLimited (day : PlainDate) (p : Finding) :
    earlyWindow day p .ruledOut = .ruledOut := by
  unfold earlyWindow
  split
  · rfl
  · cases p <;> rfl

inductive Edition where
  | fsa | praFca | extended
deriving Repr, DecidableEq

/-- General s.26 text, within the verified period. Special applications,
    savings and other routes to s.26 must be assessed separately. -/
def edition (day : PlainDate) : Option Edition :=
  if compare day generalStart == .lt || compare day reviewDay == .gt then none
  else if compare day regulatorChange == .lt then some .fsa
  else if compare day additionalRoute == .lt then some .praFca
  else some .extended

theorem unreviewedFuture (day : PlainDate) (h : compare day reviewDay = .gt) :
    edition day = none := by simp [edition, h]

/-- FSMA 2023 s.1(4). The effect of an amendment to another enactment
    immediately before revocation is preserved through that event.
    No survival through a separate subsequent repeal is inferred. -/
def atRevocation (revokedUnderSection1 amendsOtherLegislation before : Finding) : Finding :=
  match revokedUnderSection1, amendsOtherLegislation with
  | .established, .established => before
  | _, _ => .unverified

theorem preservedAtEvent (before : Finding) :
    atRevocation .established .established before = before := rfl

/-- S.26(1) alone. Each fact requires the Bank of England to have made
    the relevant original instrument under the indicated provision. -/
def originalRoute (e : Edition) (under11 under12 : Finding) : Finding :=
  match e with
  | .extended => under11.or under12
  | _ => under11

theorem priorTextRequires11 (e : Edition) (h : e ≠ .extended) (a b : Finding) :
    originalRoute e a b = a := by cases e <;> simp_all [originalRoute]

/-- S.26(3), first occurrence. The subject is the securities whose transfer
    is provided for. Both kinds of prior transfer must be excluded. -/
def transferDescription (transferProvided issuedByBankBeforeOriginal
    noOriginalTransfer noOtherSupplementalTransfer : Finding) : Finding :=
  ((transferProvided.and issuedByBankBeforeOriginal).and noOriginalTransfer).and
    noOtherSupplementalTransfer

theorem alreadyTransferred (a b c : Finding) :
    transferDescription a b .ruledOut c = .ruledOut := by cases a <;> cases b <;> rfl

/-- S.26(3), second occurrence, including the express 'whether or not'
    qualification. The kind of provision authorised by s.15(1)(b) is an input. -/
def provisionDescription (ofKind15_1_b _connectedToOriginalTransfer : Finding) : Finding :=
  ofKind15_1_b

theorem independentOfConnection (kind a b : Finding) :
    provisionDescription kind a = provisionDescription kind b := rfl

theorem cannotSelectByLabel (first second : String) :
    resolve [⟨"a", first⟩, ⟨"a", second⟩] "a" = none :=
  repeated_is_ambiguous "a" first second

/-- S.26(5) consultation checklist only. Each input denotes a legally
    sufficient prior consultation, subject to s.263(4). The applicability
    input includes independent qualification as a supplemental instrument.
    An unresolved qualification gives no checklist conclusion. -/
def consultation (day : PlainDate) (applicable fsa pra fca treasury : Finding) : Finding :=
  match applicable, edition day with
  | .established, some .fsa => fsa.and treasury
  | .established, some _ => (pra.and fca).and treasury
  | _, _ => .unverified

theorem qualificationRequired (day : PlainDate) (a b c d : Finding) :
    consultation day .unverified a b c d = .unverified := rfl

theorem treasuryRequired (day : PlainDate) (e : Edition) (h : edition day = some e)
    (a b c : Finding) : consultation day .established a b c .ruledOut = .ruledOut := by
  cases e <;> cases a <;> cases b <;> cases c <;> simp [consultation, h] <;> rfl

end UKLaw.Legislation.BankingNumbering2009
