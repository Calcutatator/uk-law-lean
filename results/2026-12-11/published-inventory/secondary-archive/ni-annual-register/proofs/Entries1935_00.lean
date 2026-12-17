import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Unemploy…", true, ["- spent"]⟩,
  ⟨"100", "National…", true, ["- spent"]⟩,
  ⟨"101", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"103", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"106", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Unemploy…", false, ["- spent"]⟩,
  ⟨"109", "Local", false, []⟩,
  ⟨"11", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"110", "County B…", false, ["- rev. 194…"]⟩,
  ⟨"111", "Local Go…", false, ["Am. -196…"]⟩,
  ⟨"112", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"113", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Joint Mi…", true, ["- spent"]⟩,
  ⟨"12", "Local Au…", true, ["- spent"]⟩,
  ⟨"120", "Joint Mi…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Factorie…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Slaughte…", true, ["- expired"]⟩,
  ⟨"129", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"13", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"130", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Unemploy…", true, ["- spent"]⟩,
  ⟨"134", "Summary …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .spent, .revocationRecorded, .spent, .spent, .local, .expired, .expired, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .local, .expired, .expired, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .spent] := by decide +kernel

