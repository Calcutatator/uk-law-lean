import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"10", "Petroleu…", true, ["- rev. 193…"]⟩,
  ⟨"100", "Transit …", true, ["- rev. 193…"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Housing …", true, ["- spent"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Intoxica…", true, ["- expired"]⟩,
  ⟨"105", "National…", true, ["- spent"]⟩,
  ⟨"106", "Estate D…", true, ["- spent"]⟩,
  ⟨"107", "Parliame…", true, ["- expired"]⟩,
  ⟨"108", "Teachers…", true, ["- rev. 193…"]⟩,
  ⟨"109", "National…", true, ["- rev. 193…"]⟩,
  ⟨"11", "Petroleu…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 4 a…", "Regs. 5 …", "Reg. 7 a…", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15A…", "Sch. rev…"]⟩,
  ⟨"110", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"111", "Unemploy…", true, ["- expired"]⟩,
  ⟨"112", "Fisherie…", true, ["- rev. 196…"]⟩,
  ⟨"113", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"114", "Meeting …", true, ["- rev. 193…"]⟩,
  ⟨"115", "Contribu…", true, ["- spent"]⟩,
  ⟨"116", "National…", true, ["- rev. 193…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Building…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Unemploy…", true, ["- spent"]⟩,
  ⟨"122", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"124", "Housing …", true, ["- spent"]⟩,
  ⟨"125", "Roads Im…", true, ["- spent"]⟩,
  ⟨"126", "National…", true, ["- spent"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "National…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"130", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Electric…", true, ["- rev. 193…"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .expired, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local] := by decide +kernel

