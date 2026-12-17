import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"101", "Mental T…", true, ["- rev. 193…"]⟩,
  ⟨"102", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Insuranc…", true, ["- spent"]⟩,
  ⟨"106", "National…", true, ["- spent"]⟩,
  ⟨"107", "National…", true, ["- rev. 193…"]⟩,
  ⟨"108", "Local", true, []⟩,
  ⟨"109", "Parliame…", true, ["- expired"]⟩,
  ⟨"11", "Road Veh…", true, ["- spent"]⟩,
  ⟨"110", "Mental T…", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Foreign …", true, ["- spent"]⟩,
  ⟨"113", "Instruct…", true, ["- rev. 193…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Local Go…", true, ["- expired"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Electric…", true, ["- spent"]⟩,
  ⟨"12", "Foreign …", true, ["- spent"]⟩,
  ⟨"120", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Companie…", true, ["- rev. 197…"]⟩,
  ⟨"125", "Companie…", true, ["- rev. 196…"]⟩,
  ⟨"126", "National…", true, ["- rev. 193…"]⟩,
  ⟨"127", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"128", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"134", "Black Sc…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .spent, .revocationRecorded, .local, .expired, .spent, .spent, .local, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .expired, .local, .spent, .spent, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

