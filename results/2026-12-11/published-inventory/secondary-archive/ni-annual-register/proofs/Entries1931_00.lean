import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"103", "Extra an…", true, ["- rev. 193…"]⟩,
  ⟨"104", "Pupil Te…", true, ["- rev. 193…"]⟩,
  ⟨"105", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"106", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"110", "No Detai…", true, []⟩,
  ⟨"111", "Treasury…", true, ["- rev. 195…"]⟩,
  ⟨"112", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"113", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"114", "Advertis…", true, ["- spent"]⟩,
  ⟨"115", "Drainage…", true, ["- spent"]⟩,
  ⟨"116", "Haypark …", true, ["- spent"]⟩,
  ⟨"117", "Unemploy…", true, ["- spent"]⟩,
  ⟨"118", "Unemploy…", true, ["- spent"]⟩,
  ⟨"119", "Unlawful…", true, ["- spent"]⟩,
  ⟨"12", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"120", "Military…", true, ["- rev. 194…"]⟩,
  ⟨"121", "No Detai…", true, []⟩,
  ⟨"122", "Bovine T…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"126", "Planning…", true, ["- rev. 194…"]⟩,
  ⟨"127", "National…", true, ["- rev. 193…"]⟩,
  ⟨"128", "Colorado…", true, ["- rev. 193…"]⟩,
  ⟨"129", "Planning…", true, ["- spent"]⟩,
  ⟨"13", "Guardian…", true, ["- spent"]⟩,
  ⟨"130", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .local, .local, .local] := by decide +kernel

