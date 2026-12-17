import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", false, []⟩,
  ⟨"10", "Health S…", true, ["- spent"]⟩,
  ⟨"100", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"101", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Binder T…", true, ["- spent"]⟩,
  ⟨"103", "Housing …", true, ["- expired"]⟩,
  ⟨"104", "Industri…", true, ["- rev. 196…"]⟩,
  ⟨"105", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"106", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"107", "General …", true, ["- rev. 194…"]⟩,
  ⟨"108", "Chartere…", true, ["- spent"]⟩,
  ⟨"109", "Armagh a…", true, ["- spent"]⟩,
  ⟨"11", "Tourist …", false, ["Am.- 195…"]⟩,
  ⟨"110", "Local Ca…", true, ["- spent"]⟩,
  ⟨"111", "Health S…", true, ["- spent"]⟩,
  ⟨"112", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"115", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"116", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"117", "Tourist …", true, ["- rev. 195…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Audit - …", false, []⟩,
  ⟨"12", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"120", "National…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Trade Sc…", true, ["- rev. 195…"]⟩,
  ⟨"122", "Housing …", true, ["- expired"]⟩,
  ⟨"123", "National…", true, ["- rev. 195…"]⟩,
  ⟨"124", "National…", true, ["- spent"]⟩,
  ⟨"125", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"126", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Public H…", true, ["- spent"]⟩,
  ⟨"129", "National…", true, ["- spent"]⟩,
  ⟨"13", "Health S…", true, ["- rev. 194…"]⟩,
  ⟨"130", "National…", true, ["- spent"]⟩,
  ⟨"131", "Public S…", false, ["- rev. wit…"]⟩,
  ⟨"132", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"133", "Factorie…", false, []⟩,
  ⟨"134", "Factorie…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

