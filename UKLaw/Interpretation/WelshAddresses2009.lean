import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Interpretation.WelshAddresses2009

open Std.Time ProvisionLifecycle

/-- Only addresses identified in the two enacted language versions. Zero
means a containing provision, or the sole Schedule for an unnumbered one. -/
inductive Subject where
  | body (n sub letter : Nat)
  | schedule (n paragraph : Nat)
deriving DecidableEq, Repr

inductive Rule where
  | approval | next | twoMonths
  | exactDay (day : PlainDate)
  | byDay (day : PlainDate)
  | noticeMissing | replaced | omitted | unresolvedDescription
deriving DecidableEq, Repr

def evaluate (cutoff approval : PlainDate) : Rule → StartReading
  | .approval => readStart cutoff .insidePublishedExtent [approval] []
  | .next => readStart cutoff .insidePublishedExtent [approval.addDays 1] []
  | .twoMonths => readStart cutoff .insidePublishedExtent [approval.addMonthsClip 2] []
  | .exactDay d => readStart cutoff .insidePublishedExtent [d] []
  | .byDay d => readStart cutoff .insidePublishedExtent [] [d]
  | _ => .noWholeAuthorityLocated

private def dec : PlainDate := ⟨2009,12,7,by decide⟩
private def jan : PlainDate := ⟨2010,1,1,by decide⟩
private def course : PlainDate := ⟨2011,1,19,by decide⟩
private def entitlement : PlainDate := ⟨2011,2,14,by decide⟩
private def july : PlainDate := ⟨2009,7,17,by decide⟩
private def april : PlainDate := ⟨2010,4,1,by decide⟩
private def auditYear : PlainDate := ⟨2011,4,1,by decide⟩
private def feb : PlainDate := ⟨2012,2,10,by decide⟩
private def march : PlainDate := ⟨2012,3,6,by decide⟩

private def learning (n : Nat) : Rule :=
  if [46,48,49,50].contains n then .twoMonths
  else if [1,12,13,14,18,20,40,41,42,43,44,45].contains n then .exactDay dec
  else if [4,7,9,11].contains n then .byDay jan
  else if n ≤ 20 then .exactDay jan
  else if n == 47 then .byDay course
  else if [28,30].contains n then .byDay entitlement
  else if [21,22,24,27,29].contains n then .exactDay entitlement
  else .exactDay course

/-- 2009/3272 Schedules 1 and 2 distribute the repeals over the three
named Acts. Savings for activities remain separate from commencement. -/
inductive RepealSubject where
  | auditCommission1998 | localGovernment1999 | localGovernment2000
deriving DecidableEq, Repr

def repealBy : RepealSubject → PlainDate
  | .localGovernment2000 => jan
  | _ => april

theorem repealBound (subject : RepealSubject) : compare (repealBy subject) april ≠ .gt := by
  cases subject <;> decide +kernel

/-- Article 3 is a remainder direction, with specified savings.
Article 4 names s.17 and s.24(2)(a) without requiring an answer to
the scope of the earlier s.17(1)(a) or the s.24 overlap. -/
private def localGovernment (n sub letter : Nat) : Rule :=
  if [48,49,50,53,54].contains n || (n == 51 && sub ≥ 4) then .approval
  else if [1,4,5,6,7,16,25,31,32,35,36,38,45,47].contains n then .exactDay july
  else if (n == 2 && sub ≥ 2) || (n == 8 && 1 ≤ sub && sub ≤ 6) ||
      (n == 15 && sub ≥ 8) then .exactDay july
  else if [37,39,40,41,42,43,44,46].contains n || (n == 51 && (sub == 2 || sub == 3)) then .exactDay jan
  else if [14,17].contains n || (n == 15 && (sub == 0 || (2 ≤ sub && sub ≤ 5))) ||
      (n == 19 && (sub == 0 || (sub == 1 && letter ≤ 2))) ||
      (n == 24 && (sub == 0 || (sub == 2 && letter ≤ 1))) then .byDay auditYear
  else .byDay april

def educationAppointment (n : Nat) : Rule :=
  if n ≥ 24 then .twoMonths
  else if n == 23 then .unresolvedDescription
  else if n ≥ 21 then .exactDay ⟨2011,9,1,by decide⟩
  else if n == 20 then .exactDay ((⟨2011,6,10,by decide⟩ : PlainDate).addDays 1)
  else if [3,7,8,11,12,17,18,19].contains n then .exactDay feb
  else .exactDay march

/-- Original addresses under a substituted section cannot be treated as
evidence that the original text took effect. -/
def educationOriginal (n : Nat) : Rule :=
  if 9 ≤ n && n ≤ 16 then .replaced else educationAppointment n

def select (measure : Nat) : Subject → Rule
  | .body n sub letter =>
    match measure with
    | 1 => learning n
    | 2 => localGovernment n sub letter
    | 3 => if n == 12 then .approval else
           if n == 4 then .exactDay ⟨2013,8,8,by decide⟩ else .exactDay ⟨2013,9,2,by decide⟩
    | 4 => if [1,3,20,21].contains n then .next else .noticeMissing
    | 5 => educationOriginal n
    | _ => .unresolvedDescription
  | .schedule n p =>
    match measure with
    | 1 => if p == 0 then .byDay course else
           if p ≤ 10 then .exactDay course else .exactDay dec
    | 2 => if n == 2 || n == 3 then .exactDay jan else .byDay april
    | 4 => .next
    | 5 => if p ≥ 10 then .approval else if p ≥ 6 then .omitted else .unresolvedDescription
    | _ => .unresolvedDescription

theorem replacementBlocksOriginal (cutoff assent : PlainDate) (n : Nat) (lo : 9 ≤ n) (hi : n ≤ 16) :
    evaluate cutoff assent (educationOriginal n) = .noWholeAuthorityLocated := by
  simp [educationOriginal, lo, hi, evaluate]

theorem noDateFromAppointmentAlone (cutoff assent : PlainDate) :
    evaluate cutoff assent (select 4 (.body 2 0 0)) = .noWholeAuthorityLocated := by rfl

theorem noStartFromOmission (cutoff assent : PlainDate) :
    evaluate cutoff assent (select 5 (.schedule 0 9)) = .noWholeAuthorityLocated := by rfl

theorem noWholeFromInconsistentPart (cutoff assent : PlainDate) :
    evaluate cutoff assent (select 5 (.body 23 0 0)) = .noWholeAuthorityLocated := by rfl

/-- 2012/320 art.4. The saving is confined to the two specified amendments,
and only during the force of the s.17 regulations. This does not determine
whether any such regulations were in force on any particular day. -/
inductive Authority where
  | carmarthenshire | wrexham | otherWelsh | unknown
deriving DecidableEq, Repr

def savedTreatment (n sub : Nat) (area : Authority) (regulations : Finding) : Finding :=
  if (n != 4 && n != 5) || sub != 2 then .ruledOut else
  match area, regulations with
  | .carmarthenshire, _ | .wrexham, _ | _, .ruledOut => .ruledOut
  | .otherWelsh, .established => .established
  | _, _ => .unverified

theorem savingNeedsRegulations (n sub : Nat) (area : Authority) :
    savedTreatment n sub area .ruledOut = .ruledOut := by
  unfold savedTreatment
  split
  · rfl
  · cases area <;> rfl

theorem noWrexhamSaving (n sub : Nat) (status : Finding) :
    savedTreatment n sub .wrexham status = .ruledOut := by
  unfold savedTreatment
  split <;> rfl

/-- WSI 2012/321 reg.1(1)–(2) gave the pilot a 30 June 2015
end-of-day sunset. WSI 2014/3267 regs.1–2 revoked both the pilot
and the linked article 4 from 5 January 2015. -/
def pilotOn (d : PlainDate) : Finding :=
  if compare d march == .lt then .ruledOut
  else if compare d (⟨2015,1,5,by decide⟩ : PlainDate) != .lt then .ruledOut
  else if compare d (⟨2015,6,30,by decide⟩ : PlainDate) == .gt then .ruledOut
  else .established

theorem revocationControls (d : PlainDate)
    (h : compare d (⟨2015,1,5,by decide⟩ : PlainDate) ≠ .lt) :
    pilotOn d = .ruledOut := by
  simp [pilotOn, bne_iff_ne, h]

end UKLaw.Interpretation.WelshAddresses2009
