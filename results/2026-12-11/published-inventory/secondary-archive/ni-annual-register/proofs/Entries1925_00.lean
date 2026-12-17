import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"10", "Trade Bo…", true, ["- rev. 192…"]⟩,
  ⟨"100", "Estate D…", true, ["- spent"]⟩,
  ⟨"101", "Local", true, ["- spent"]⟩,
  ⟨"102", "Parliame…", true, ["- spent"]⟩,
  ⟨"103", "Civil Se…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Intoxica…", true, ["- rev. 192…"]⟩,
  ⟨"105", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"106", "Ulster L…", true, ["- spent"]⟩,
  ⟨"107", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"108", "Local", true, ["- rev. 195…"]⟩,
  ⟨"109", "Contribu…", true, ["- rev. 195…"]⟩,
  ⟨"11", "District…", true, ["- spent"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Local", true, ["- spent"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Ulster L…", true, []⟩,
  ⟨"114", "Salaries…", true, []⟩,
  ⟨"115", "Elementa…", true, ["- spent"]⟩,
  ⟨"116", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"117", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"118", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"119", "Local", true, ["- rev. 193…"]⟩,
  ⟨"12", "National…", true, ["- rev. 192…"]⟩,
  ⟨"120", "Contribu…", true, ["- spent"]⟩,
  ⟨"121", "Housing …", true, []⟩,
  ⟨"122", "Local", true, ["- rev. 194…"]⟩,
  ⟨"123", "Rule Mak…", true, ["- rev. 192…"]⟩,
  ⟨"124", "National…", true, []⟩,
  ⟨"125", "National…", true, ["- spent"]⟩,
  ⟨"126", "Contribu…", true, ["- spent"]⟩,
  ⟨"127", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"128-150", "Local", true, ["- rev. 193…"]⟩,
  ⟨"13", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"14", "No Detai…", true, []⟩,
  ⟨"15", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"151", "Prolonga…", true, ["- rev. 193…"]⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Land Val…", true, ["- spent"]⟩,
  ⟨"154", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .spent, .local] := by decide +kernel

