import UKLaw.Interpretation.StatutoryConstruction
import UKLaw.Evidence

namespace UKLaw.Legislation.NorthernIrelandWaiting

open Std.Time Interpretation.StatutoryConstruction

/-- The order in which the provisions actually appear and their printed references. -/
structure Links where
  prohibition : Nat
  exceptions : Nat
  revocations : Nat
  exceptionRef : Nat
  prohibitionRefs : List Nat
  revocationRef : Nat
deriving DecidableEq, Repr

def Links.wrongWaitingReferences (l : Links) : Nat :=
  (if l.exceptionRef == l.exceptions then 0 else 1) +
    (l.prohibitionRefs.filter (· != l.prohibition)).length

/-- The two Belfast prints have three distinct paragraphs referring back
    to the prohibition. Missing paragraphs cannot establish agreement. -/
def Links.complete (l : Links) : Bool :=
  l.prohibition > 0 && l.prohibition < l.exceptions && l.exceptions < l.revocations &&
  l.exceptionRef > 0 && l.prohibitionRefs.length == 3 && l.prohibitionRefs.all (· > 0)

def Links.consistent (l : Links) : Bool :=
  l.complete && l.wrongWaitingReferences == 0 && l.revocationRef == l.revocations

inductive CodeReference where
  | currentDefinition | actMistitled | omittedSchedule | other
deriving DecidableEq, Repr

/-- This checks the name of the Act supplying the definition. A reference
    to the former code is a separate question of statutory construction. -/
def codeReference (schedule title : String) : CodeReference :=
  if schedule == "3A" && title == "Communications Act 2003" then .currentDefinition
  else if schedule == "3A" && title == "Telecommunications Act 2003" then .actMistitled
  else if schedule == "2" && title == "Telecommunications Act 1984" then .omittedSchedule
  else .other

/-- Digital Economy Act 2017 Schedule 3 paragraph 2(1) is limited to
    earlier enactments. The remaining interpretive questions are separate. -/
def eligibleForCodeSubstitution (made commencement : PlainDate)
    (eligibleEnactment contraryContext : Finding) : Finding :=
  if compare made commencement != .lt then .ruledOut
  else eligibleEnactment.and contraryContext.not

/-- The source rule is the article directing revocation. A heading alone
    cannot establish the extent of the revocation of a listed item. -/
def wholeOrderListed (governed titleMatches numberMatches whole : Bool) : Finding :=
  if !governed || !titleMatches || !numberMatches then .unverified
  else if whole then .established else .ruledOut

/-- A schedule heading with the wrong number cannot supply an operative exception.
    A possible correction also needs a legal basis for applying that construction. -/
def exceptionLinked (l : Links) (proposed : DraftingEvidence) (adopted : Finding) : Finding :=
  if !l.complete then .unverified
  else if l.wrongWaitingReferences == 0 then .established
  else if correctionWithinPower proposed == .established && adopted == .established
       then .established else .unverified

theorem discrepancyAloneDoesNotCorrect (l : Links) (h : l.wrongWaitingReferences ≠ 0)
    (e : DraftingEvidence) : exceptionLinked l e .unverified = .unverified := by
  simp [exceptionLinked, h]

theorem missingParagraphsCannotEstablishALink (l : Links) (h : l.prohibitionRefs.length ≠ 3)
    (e : DraftingEvidence) (adopted : Finding) : exceptionLinked l e adopted = .unverified := by
  simp [exceptionLinked, Links.complete, h]

structure Window where
  lastWeekday : Nat
  times : List (Nat × Nat)
  schoolPeriod : Bool
deriving DecidableEq, Repr

/-- S.R. 2025/97 art. 11(a)–(p). Minute pairs preserve the written boundaries.
    An empty list means all day. ISO weekday 1 is Monday. -/
def belfastWindow (part : Nat) : Option Window :=
  match part with
  | 1 | 2 | 13 => some ⟨7, [], false⟩
  | 3 | 4 | 14 => some ⟨6, [(420, 1140)], false⟩
  | 5 | 15 => some ⟨6, [(480, 1080)], false⟩
  | 6 | 20 => some ⟨5, [(480, 1080)], false⟩
  | 7 => some ⟨5, [(570, 990)], false⟩
  | 8 => some ⟨5, [(510, 570), (810, 930)], true⟩
  | 9 => some ⟨6, [(600, 900)], false⟩
  | 10 => some ⟨5, [(510, 1080)], false⟩
  | 11 => some ⟨6, [(480, 990)], false⟩
  | 12 => some ⟨5, [(480, 1110)], false⟩
  | 16 => some ⟨6, [(480, 1110)], false⟩
  | 17 | 18 => some ⟨7, [(480, 1080)], false⟩
  | 19 => some ⟨5, [(510, 960)], false⟩
  | 21 => some ⟨5, [(540, 900)], false⟩
  | 22 => some ⟨5, [(510, 990)], false⟩
  | 23 => some ⟨5, [(480, 960)], false⟩
  | _ => none

/-- S.R. 2026/142 arts. 1(2), 14. Only Part numbers in Schedule 3. -/
def dungannonWindow : Nat → Option Window
  | 1 | 3 => some ⟨7, [], false⟩
  | 2 | 4 => some ⟨6, [(495, 1095)], false⟩
  | _ => none

/-- Check the stated calendar period without choosing an interpretation
    at the exact instants described by “between”. -/
def Window.coversWithStart (w : Window) (time : CivilInstant) (includes31August : Finding) : Finding :=
  let day := time.day
  let annual := day.month.val * 100 + day.day.val
  let seconds := time.secondOfDay.val
  if day.weekday.toOrdinal.val > w.lastWeekday then .ruledOut
  else if w.schoolPeriod && !(annual >= 831 || annual <= 630) then .ruledOut
  else
    let season := if w.schoolPeriod && annual == 831 then includes31August else .established
    let clock := if w.times.isEmpty || w.times.any (fun p => p.1 * 60 < seconds && seconds < p.2 * 60)
                 then Finding.established
                 else if w.times.any (fun p => seconds == p.1 * 60 || seconds == p.2 * 60)
                 then .unverified else .ruledOut
    season.and clock

/-- S.R. 2025/97 art 11(f) says "from" 31 August. Section 39(2) of
    the Interpretation Act (Northern Ireland) 1954 excludes the starting
    day where applicable. Leave the annual boundary open without a
    finding on the construction of this recurring period. -/
def Window.covers (w : Window) (time : CivilInstant) : Finding :=
  w.coversWithStart time .unverified

/-- S.R. 2026/142 art 15(1) refers to Schedule 2 (loading bays), although
    art 14 imposes the waiting restriction on Schedule 3 roads. Membership
    of one schedule cannot establish membership of the other. -/
def dungannonGeneralException (onSchedule2 applicableGround : Finding) : Finding :=
  onSchedule2.and applicableGround

/-- Article 15(2) separately extends the loading exception to Parts 1
    and 2 of Schedule 3, subject to necessity and the location requirement. -/
def dungannonLoadingException (part : Nat) (onCarriageway reasonablyNecessary : Finding) : Finding :=
  match part with
  | 1 | 2 => onCarriageway.and reasonablyNecessary
  | 3 | 4 => .ruledOut
  | _ => .unverified

/-- Printed art. 12(2) and (3). The caller must separately establish
    reasonable necessity, the carriageway, and the legal link to art. 11. -/
def loadingHours (part : Nat) (time : CivilInstant) : Finding :=
  if [1,3,5,6,7,8,9,10,11,12,17,19,21,22,23].contains part then .established
  else if part == 13 && time.day.weekday.toOrdinal.val == 7 then .established
  else if part == 13 || part == 14 then Window.covers ⟨6, [(600, 840)], false⟩ time
  else if (belfastWindow part).isSome then .ruledOut else .unverified

/-- Article 12(1)(a) and (4). The duration is the period for which some
    one part of the carriageway was continuously beneath the vehicle or its load.
    Physical movement alone does not reset that period. -/
def boardingCondition (necessary : Finding) (samePlaceSeconds : Nat) : Finding :=
  if samePlaceSeconds > 120 then .ruledOut else necessary

/-- Scope of the written rule only. A scheduled location, the validity of
    later changes and any other applicable law are separate factual inputs. -/
def waitingRule (starts : PlainDate) (time : CivilInstant) (period : Option Window)
    (listed exceptionCondition link : Finding) : Finding :=
  if compare time.day starts == .lt then .ruledOut else
  match period with
  | none => .unverified
  | some window =>
    let base := listed.and (window.covers time)
    match exceptionCondition, link with
    | .ruledOut, _ => base
    | .established, .established => .ruledOut
    | _, _ => base.and .unverified

theorem boardingTimeBoundary :
    boardingCondition .established 120 = .established ∧
    boardingCondition .established 121 = .ruledOut := by decide +kernel

theorem everyBelfastPartHasHours :
    (List.range 23).all (fun n => (belfastWindow (n + 1)).isSome) = true := by decide +kernel

end UKLaw.Legislation.NorthernIrelandWaiting
