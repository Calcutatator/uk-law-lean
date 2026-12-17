import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.Commencement
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.SocialHousing2013

open Std.Time Interpretation
open Interpretation.AppointedCommencement (Territory)

/- Prevention of Social Housing Fraud Act 2013 as enacted. The two
   appointments concern the relation to England or Wales in s. 12(3).
   The separate s. 12(2) extent of an amendment requires the target law. -/
inductive Relation where
  | england | wales
deriving DecidableEq, Repr

inductive ExtentBasis where
  | ordinary
  | amendment (targetExtentInTerritory : Finding)
deriving DecidableEq, Repr

def extent (territory : Territory) (basis : ExtentBasis) : Finding :=
  match basis with
  | .amendment target => target
  | .ordinary => match territory with
    | .england | .wales => .established
    | .scotland | .northernIreland => .ruledOut

def royalAssent : PlainDate := ⟨2013, 1, 31, by decide +kernel⟩

/-- S.I. 2013/2622 and W.S.I. 2013/2861 respectively. -/
def made : Relation → PlainDate
  | .england => ⟨2013, 10, 14, by decide +kernel⟩
  | .wales => ⟨2013, 11, 4, by decide +kernel⟩

def appointedDay (area : Relation) : PlainDate := (made area).addDays 1

/-- Zero-based indices range over ss. 1–11 and Sch. paras 1–31. -/
inductive Appointed where
  | section (index : Fin 11)
  | paragraph (index : Fin 31)
deriving DecidableEq, Repr

def Appointed.citation : Appointed → String
  | .section i => "section/" ++ toString (i.val + 1)
  | .paragraph i => "schedule/paragraph/" ++ toString (i.val + 1)

inductive Provision where
  | section12
  | byOrder (part : Appointed)
deriving DecidableEq, Repr

/-- Each art. 2 appoints everything except s. 12 for its own area.
    Interpretation Act 1978 s. 4 supplies the beginning of each day. -/
def originalStart (p : Provision) (area : Relation) : Assessment CivilInstant :=
  commencement1978 .parliamentAct (some royalAssent) (match p with
    | .section12 => .noProvision
    | .byOrder _ => .specifiedDay (appointedDay area))

theorem section12IndependentOfBothOrders (area : Relation) :
    originalStart .section12 area = .established (.beginningOfDay royalAssent) := by
  rfl

theorem twoAppointments (part : Appointed) :
    originalStart (.byOrder part) .england =
      .established (.beginningOfDay ⟨2013, 10, 15, by decide +kernel⟩) ∧
    originalStart (.byOrder part) .wales =
      .established (.beginningOfDay ⟨2013, 11, 5, by decide +kernel⟩) := by
  constructor <;> rfl

inductive Association where
  | aidAbetCounselProcure
  | attemptOrConspire
  | seriousCrimeAct2007Part2
deriving DecidableEq, Repr

/-- The caller establishes the charged offence and any s. 11(10) connection
    with an offence under s. 1 or 2. A summary trial alone does not establish
    that the associated charge is a summary offence. -/
inductive Charge where
  | section1_1 | section2_1 | section1_2 | section2_2
  | associated (basis : Association) (summaryOffence : Finding)
  | unrelated
deriving DecidableEq, Repr

def Charge.specialTimeLimit : Charge → Finding
  | .section1_1 | .section2_1 => .established
  | .section1_2 | .section2_2 | .unrelated => .ruledOut
  | .associated _ summary => summary

/-- The power in s. 3(5)–(6) has a wider set of charges than the time
    limit. Authority status under s. 11(8) is an external finding. -/
def localAuthorityPower (charge : Charge) (qualifies _isOrWasLandlord _inArea : Finding) : Finding :=
  match charge with
  | .unrelated => .ruledOut
  | _ => qualifies

theorem landlordAndLocalityImmaterial (charge : Charge) (qualifies landlord inArea : Finding) :
    localAuthorityPower charge qualifies landlord inArea =
      localAuthorityPower charge qualifies .ruledOut .ruledOut := rfl

inductive Certificate where
  | absent
  | signed (statedDay : PlainDate)
  | purportsSigned (statedDay : PlainDate) (contraryProved : Bool)
deriving DecidableEq, Repr

/-- Section 3(3). A certificate here states when evidence sufficient in
    the prosecutor's opinion came to the prosecutor's knowledge. -/
def knowledge (certificate : Certificate) (otherwiseEstablished : Option PlainDate) : Option PlainDate :=
  match certificate with
  | .signed day | .purportsSigned day false => some day
  | .absent | .purportsSigned _ true => otherwiseEstablished

theorem presumedSignatureIsConclusive (day : PlainDate) (other : Option PlainDate) :
    knowledge (.purportsSigned day false) other = some day := rfl

inductive Conduct where
  | single (day : PlainDate)
  | continuous (firstDay lastDay : PlainDate)
deriving DecidableEq, Repr

def Conduct.first : Conduct → PlainDate
  | .single day | .continuous day _ => day

def Conduct.anchor : Conduct → PlainDate
  | .single day | .continuous _ day => day

inductive Timing where
  | outsideSpecialLimit | needsClassification
  | beforeCommencement | spansCommencement | invalidChronology
  | pastThreeYears | needsAnniversary | needsKnowledge
  | outsideKnowledgeWindow | withinBoth
deriving DecidableEq, Repr

def knowledgeMonths : Nat := 6
def outerYears : Nat := 3

/-- The period in s. 3(1) includes the knowledge day. The s. 3(2)
    prohibition is for *more than* three years. At day granularity
    the corresponding anniversary is included (Explanatory Notes para 13).
    Where a leap day has no corresponding date, reserve the boundary. -/
def periods (anchor brought : PlainDate) (known : Option PlainDate) : Timing :=
  let anniversary := anchor.addYearsClip (Year.Offset.ofNat outerYears)
  if (compare brought anniversary).isGT then .pastThreeYears
  else if anniversary.day != anchor.day && brought == anniversary then .needsAnniversary
  else match known with
    | none => .needsKnowledge
    | some day =>
      if (compare brought day).isLT ||
          (compare brought (Periods.lastDayBeginningWith day knowledgeMonths)).isGT then
        .outsideKnowledgeWindow
      else .withinBoth

theorem laterKnowledgeCannotExtendOuterLimit (anchor brought : PlainDate) (known : Option PlainDate)
    (late : compare brought (anchor.addYearsClip (Year.Offset.ofNat outerYears)) = .gt) :
    periods anchor brought known = .pastThreeYears := by
  simp [periods, late, Ordering.isGT]

theorem withinBothRequiresEvidenceAndBothBounds (anchor brought : PlainDate) (known : Option PlainDate)
    (h : periods anchor brought known = .withinBoth) :
    (compare brought (anchor.addYearsClip (Year.Offset.ofNat outerYears))).isGT = false ∧
      ∃ day, known = some day ∧ (compare brought day).isLT = false ∧
        (compare brought (Periods.lastDayBeginningWith day knowledgeMonths)).isGT = false := by
  unfold periods at h
  dsimp only at h
  split at h
  · contradiction
  next outer =>
    refine ⟨Bool.eq_false_iff.mpr outer, ?_⟩
    split at h
    · contradiction
    cases known with
    | none => contradiction
    | some day =>
      refine ⟨day, rfl, ?_⟩
      dsimp only at h
      split at h
      · contradiction
      next inner => simpa only [Bool.or_eq_true, not_or, Bool.eq_false_iff] using inner

/-- Checks only the original special timing provisions in s. 3(1)–(4).
    Evidence must identify the conduct dates and when proceedings were
    brought. No conclusion on guilt, continuing force or other limits. -/
def timing (area : Relation) (charge : Charge) (conduct : Conduct) (brought : PlainDate)
    (certificate : Certificate) (otherKnowledge : Option PlainDate) : Timing :=
  match charge.specialTimeLimit with
  | .ruledOut => .outsideSpecialLimit
  | .unverified => .needsClassification
  | .established =>
    if (compare conduct.anchor conduct.first).isLT || (compare brought conduct.anchor).isLT then
      .invalidChronology
    else if (compare conduct.anchor (appointedDay area)).isLT then .beforeCommencement
    else if (compare conduct.first (appointedDay area)).isLT then .spansCommencement
    else periods conduct.anchor brought (knowledge certificate otherKnowledge)

end UKLaw.Legislation.SocialHousing2013
