import UKLaw.Legislation.Finance2025PillarTwo

open UKLaw.Finance2025.PillarTwo

set_option maxHeartbeats 0
set_option maxRecDepth 8192

def checkedClauses : List (Clause × Timing) := [
  (⟨11, []⟩, .firstPeriod),
  (⟨12, []⟩, .electionMayChangePeriod),
  (⟨13, []⟩, .electionMayChangePeriod),
  (⟨14, []⟩, .electionMayChangePeriod),
  (⟨15, []⟩, .electionMayChangePeriod),
  (⟨16, []⟩, .electionMayChangePeriod),
  (⟨17, []⟩, .electionMayChangePeriod),
  (⟨18, []⟩, .ordinaryPeriod),
  (⟨19, []⟩, .ordinaryPeriod),
  (⟨20, []⟩, .ordinaryPeriod),
  (⟨21, []⟩, .ordinaryPeriod),
  (⟨22, []⟩, .ordinaryPeriod),
  (⟨23, []⟩, .ordinaryPeriod),
  (⟨24, []⟩, .ordinaryPeriod),
  (⟨25, []⟩, .electionMayChangePeriod),
  (⟨26, []⟩, .electionMayChangePeriod),
  (⟨27, []⟩, .electionMayChangePeriod),
  (⟨28, []⟩, .electionMayChangePeriod),
  (⟨29, []⟩, .electionMayChangePeriod),
  (⟨30, []⟩, .electionMayChangePeriod),
  (⟨31, []⟩, .electionMayChangePeriod),
  (⟨32, []⟩, .electionMayChangePeriod),
  (⟨33, []⟩, .electionMayChangePeriod),
  (⟨34, []⟩, .electionMayChangePeriod),
  (⟨35, []⟩, .electionMayChangePeriod),
  (⟨36, []⟩, .electionMayChangePeriod),
  (⟨37, []⟩, .electionMayChangePeriod),
  (⟨38, []⟩, .electionMayChangePeriod),
  (⟨39, ["a"]⟩, .ordinaryPeriod),
  (⟨39, ["b"]⟩, .ordinaryPeriod),
  (⟨39, ["c"]⟩, .ordinaryPeriod),
  (⟨39, ["d"]⟩, .firstPeriod),
  (⟨39, ["e"]⟩, .electionMayChangePeriod),
  (⟨40, []⟩, .electionMayChangePeriod),
  (⟨41, []⟩, .electionMayChangePeriod),
  (⟨42, []⟩, .electionMayChangePeriod),
  (⟨43, []⟩, .electionMayChangePeriod),
  (⟨44, []⟩, .electionMayChangePeriod),
  (⟨45, []⟩, .electionMayChangePeriod),
  (⟨46, []⟩, .electionMayChangePeriod),
  (⟨47, ["1"]⟩, .firstPeriodWithAccrualCutoff),
  (⟨47, ["3"]⟩, .firstPeriod),
  (⟨47, ["4"]⟩, .firstPeriod),
  (⟨47, ["5"]⟩, .firstPeriod),
  (⟨48, []⟩, .firstPeriod),
  (⟨49, []⟩, .electionMayChangePeriod),
  (⟨50, []⟩, .electionMayChangePeriod),
  (⟨51, ["1", "a"]⟩, .firstPeriod),
  (⟨51, ["1", "b"]⟩, .firstPeriod),
  (⟨51, ["1", "c", "i"]⟩, .firstPeriod),
  (⟨51, ["1", "c", "ii"]⟩, .firstPeriod),
  (⟨51, ["1", "d"]⟩, .firstPeriod),
  (⟨51, ["1", "e", "i"]⟩, .firstPeriod),
  (⟨51, ["1", "e", "ii"]⟩, .firstPeriod),
  (⟨51, ["1", "e", "iii"]⟩, .firstPeriod),
  (⟨51, ["1", "e", "iv"]⟩, .firstPeriod),
  (⟨51, ["1", "f"]⟩, .firstPeriodWithDeemedCommencement),
  (⟨51, ["2", "a"]⟩, .firstPeriod),
  (⟨51, ["2", "b"]⟩, .firstPeriod),
  (⟨51, ["2", "c", "i"]⟩, .firstPeriod),
  (⟨51, ["2", "c", "ii"]⟩, .firstPeriod),
  (⟨51, ["2", "d"]⟩, .firstPeriod),
  (⟨51, ["2", "e", "i"]⟩, .firstPeriod),
  (⟨51, ["2", "e", "ii"]⟩, .firstPeriod),
  (⟨51, ["2", "e", "iii"]⟩, .firstPeriod),
  (⟨51, ["2", "e", "iv"]⟩, .firstPeriod),
  (⟨51, ["2", "f"]⟩, .firstPeriodWithDeemedCommencement),
  (⟨51, ["3", "a", "i"]⟩, .firstPeriod),
  (⟨51, ["3", "a", "ii"]⟩, .firstPeriod),
  (⟨51, ["3", "a", "iii"]⟩, .firstPeriod),
  (⟨51, ["3", "b", "i"]⟩, .firstPeriodWithDeemedCommencement),
  (⟨51, ["3", "b", "ii"]⟩, .firstPeriod),
  (⟨51, ["3", "b", "iii"]⟩, .firstPeriod),
  (⟨51, ["3", "b", "iv"]⟩, .firstPeriodWithDeemedCommencement),
  (⟨52, []⟩, .firstPeriod),
  (⟨53, []⟩, .electionMayChangePeriod),
  (⟨54, []⟩, .electionMayChangePeriod),
  (⟨55, []⟩, .electionMayChangePeriod),
  (⟨56, []⟩, .electionMayChangePeriod),
  (⟨57, []⟩, .electionMayChangePeriod),
  (⟨58, []⟩, .electionMayChangePeriod),
  (⟨59, []⟩, .electionMayChangePeriod),
  (⟨60, []⟩, .electionMayChangePeriod),
  (⟨61, []⟩, .electionMayChangePeriod),
  (⟨62, []⟩, .electionMayChangePeriod),
  (⟨63, []⟩, .electionMayChangePeriod),
  (⟨64, []⟩, .electionMayChangePeriod),
  (⟨65, []⟩, .electionMayChangePeriod),
  (⟨66, []⟩, .firstPeriod),
  (⟨67, []⟩, .electionMayChangePeriod),
  (⟨68, []⟩, .electionMayChangePeriod),
  (⟨69, []⟩, .electionMayChangePeriod),
  (⟨70, []⟩, .electionMayChangePeriod),
  (⟨71, []⟩, .electionMayChangePeriod),
]

example : checkedClauses.all
    (fun (clause, timing) => decide (timingFor clause = some timing)) = true := by
  decide +kernel

example : earlierActAssent = ⟨2023, 7, 11, by decide +kernel⟩ := by decide +kernel

example : firstPeriod = ⟨2023, 12, 31, by decide +kernel⟩ := by decide +kernel

example : ordinaryAmendmentPeriod = ⟨2024, 12, 31, by decide +kernel⟩ := by decide +kernel

example : amendmentAssent = ⟨2025, 3, 20, by decide +kernel⟩ := by decide +kernel

example : accrualCutoff = ⟨2024, 3, 14, by decide +kernel⟩ := by decide +kernel

example : specifiedTerritoryDeemedDate = ⟨2024, 11, 7, by decide +kernel⟩ := by decide +kernel

example : consentWindowDays = 60 := by decide +kernel

example : omittingClause .section201Subsection4 = ⟨49, ["3"]⟩ := by decide +kernel

example : omittingClause .section220Subsection2 = ⟨66, ["b"]⟩ := by decide +kernel
