import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Road and…", true, ["- spent"]⟩,
  ⟨"100", "Unemploy…", true, ["- spent"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "National…", true, ["- rev. 193…"]⟩,
  ⟨"104", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"105", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"106", "County C…", true, ["- rev. 194…"]⟩,
  ⟨"107", "Local Go…", true, ["- rev. 193…"]⟩,
  ⟨"108", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"109", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"11", "Road and…", true, ["- expired"]⟩,
  ⟨"110", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Intoxica…", true, ["- expired"]⟩,
  ⟨"113", "Gas Cyli…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Butter a…", true, ["- spent"]⟩,
  ⟨"115", "Rural Di…", true, ["- spent"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Unemploy…", true, ["- spent"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"12", "Goods Ve…", true, ["- spent"]⟩,
  ⟨"120", "National…", true, ["- expired"]⟩,
  ⟨"121", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"122", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Unemploy…", true, ["- spent"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Unemploy…", true, ["- spent"]⟩,
  ⟨"126", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"127", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"128", "Unemploy…", true, ["- spent"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Petty Se…", true, ["- spent"]⟩,
  ⟨"132", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"133", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"134", "Eggs, Ma…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .spent, .local, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .local, .expired, .revocationRecorded, .spent, .spent, .local, .spent, .local, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

