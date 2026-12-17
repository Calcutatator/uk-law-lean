import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Street T…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"104", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"105", "Probatio…", true, ["- rev. 193…"]⟩,
  ⟨"106", "Reserve …", true, ["- rev. 194…"]⟩,
  ⟨"107", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"108", "Dangerou…", true, ["- spent"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Workmen'…", false, ["Am. -193…"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Royal Ul…", true, ["- rev. 193…"]⟩,
  ⟨"113", "Special …", true, ["- spent"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "National…", true, ["- spent"]⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Local Go…", true, ["- rev. 193…"]⟩,
  ⟨"128", "Public B…", true, ["- spent"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"131", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .local, .local, .revocationRecorded, .spent, .local, .local, .local, .local, .local, .local, .spent, .local, .local, .local, .local, .local, .local, .local, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .local, .local, .local] := by decide +kernel

