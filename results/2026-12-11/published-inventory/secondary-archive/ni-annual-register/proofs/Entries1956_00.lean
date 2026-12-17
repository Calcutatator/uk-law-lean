import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Poor Per…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"103", "Housing …", true, ["- expired"]⟩,
  ⟨"104", "Headage …", true, ["- expired"]⟩,
  ⟨"105", "Births, …", false, []⟩,
  ⟨"106", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Housing …", true, ["- spent"]⟩,
  ⟨"109", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"11", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"110", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"114", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Pharmace…", true, ["- spent"]⟩,
  ⟨"116", "Process …", true, ["- rev. 196…"]⟩,
  ⟨"117", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"118", "Poisons …", true, ["- spent"]⟩,
  ⟨"119", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"12", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"120", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Workmen'…", true, ["- spent"]⟩,
  ⟨"122", "Family A…", true, ["- spent"]⟩,
  ⟨"123", "Malone T…", true, ["- expired"]⟩,
  ⟨"124", "Roads (S…", false, ["Am.- 195…", "Sch. 1 a…", "Sch. I r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"125", "Road Tra…", true, ["- spent"]⟩,
  ⟨"126", "National…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Workmen'…", true, ["- rev. 196…"]⟩,
  ⟨"128", "Marketin…", true, ["- spent"]⟩,
  ⟨"129", "Belfast …", false, []⟩,
  ⟨"13", "National…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"131", "Silage P…", true, ["- expired"]⟩,
  ⟨"132", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"133", "Marketin…", true, ["- expired"]⟩,
  ⟨"134", "Motor Ve…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .expired, .expired, .noClassifiedEnding, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded] := by decide +kernel

