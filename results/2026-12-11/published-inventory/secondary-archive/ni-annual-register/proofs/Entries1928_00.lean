import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Parliame…", true, ["- expired"]⟩,
  ⟨"102", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"103", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"104", "Governme…", true, ["- spent"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"107", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"108", "Foot-and…", true, ["- spent"]⟩,
  ⟨"109", "Licensin…", true, ["- rev. 195…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Road Fun…", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Fisherie…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Weights …", true, ["- spent"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Industri…", false, []⟩,
  ⟨"119", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Dangerou…", true, ["- spent"]⟩,
  ⟨"121", "Educatio…", true, ["- spent"]⟩,
  ⟨"122", "National…", true, ["- spent"]⟩,
  ⟨"123", "Unemploy…", true, ["- spent"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Roads Im…", true, ["- spent"]⟩,
  ⟨"127", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Rating a…", true, ["- spent"]⟩,
  ⟨"131", "Malone T…", true, ["- rev. 192…"]⟩,
  ⟨"132", "Non-Cont…", true, ["- rev. 193…"]⟩,
  ⟨"133", "National…", true, ["- expired"]⟩,
  ⟨"134", "Public H…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .expired, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .local, .local, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .noClassifiedEnding, .spent, .local, .spent, .spent, .spent, .spent, .local, .local, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent] := by decide +kernel

