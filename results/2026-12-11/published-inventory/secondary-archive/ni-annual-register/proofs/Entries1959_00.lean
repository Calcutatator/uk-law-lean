import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Erne Dra…", true, ["- spent"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Silage P…", true, ["- expired"]⟩,
  ⟨"103", "Acreage …", true, ["- expired"]⟩,
  ⟨"104", "Game Pre…", true, ["- expired"]⟩,
  ⟨"105", "National…", false, ["Am. - 19…"]⟩,
  ⟨"106", "Superann…", true, ["- spent"]⟩,
  ⟨"107", "Family A…", false, ["Am. - 19…"]⟩,
  ⟨"108", "National…", true, ["- spent"]⟩,
  ⟨"109", "National…", true, ["- rev. 196…"]⟩,
  ⟨"11", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"110", "Ulster T…", true, ["- rev. 196…"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"113", "National…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Transpor…", true, ["- spent"]⟩,
  ⟨"115", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"116", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"117", "Intoxica…", true, ["- expired"]⟩,
  ⟨"118", "National…", false, []⟩,
  ⟨"119", "Aid to I…", true, ["- rev. 196…"]⟩,
  ⟨"12", "Swine Fe…", true, ["- rev. 195…"]⟩,
  ⟨"120", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"121", "Blackfac…", true, ["- rev. by …"]⟩,
  ⟨"122", "Increase…", false, []⟩,
  ⟨"123", "National…", false, []⟩,
  ⟨"124", "National…", false, []⟩,
  ⟨"125", "Marketin…", false, []⟩,
  ⟨"126", "National…", true, ["- spent"]⟩,
  ⟨"127", "Housing …", true, ["- spent"]⟩,
  ⟨"128", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"129", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"13", "Housing …", true, ["- spent"]⟩,
  ⟨"130", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"131", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"132", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"133", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Milk Mar…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .spent, .local, .expired, .expired, .expired, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

