import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"100", "Marketin…", true, ["- expired"]⟩,
  ⟨"101", "Rules Pu…", true, ["- spent"]⟩,
  ⟨"102", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"103", "Parliame…", true, ["- expired"]⟩,
  ⟨"104", "National…", true, ["- spent"]⟩,
  ⟨"105", "Contribu…", true, ["- spent"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"108", "Local", true, []⟩,
  ⟨"109", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"111", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"112", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"113", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"114", "National…", true, ["- rev. 193…"]⟩,
  ⟨"115", "Petty Se…", true, ["- spent"]⟩,
  ⟨"116", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Weights …", true, ["- spent"]⟩,
  ⟨"119", "Contribu…", true, ["- spent"]⟩,
  ⟨"12", "National…", true, ["- spent"]⟩,
  ⟨"120", "Contribu…", true, ["- spent"]⟩,
  ⟨"121", "Milk (Eq…", true, ["- expired"]⟩,
  ⟨"122", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"124", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"125", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"126", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"127", "Contribu…", true, ["- spent"]⟩,
  ⟨"128", "Exported…", true, ["- expired"]⟩,
  ⟨"129", "National…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"131", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"132", "Unemploy…", true, ["- spent"]⟩,
  ⟨"133", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"134", "Marketin…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .expired, .spent, .spent, .expired, .spent, .spent, .local, .expired, .local, .spent, .local, .spent, .spent, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .local, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

