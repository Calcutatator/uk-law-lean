import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Parliame…", true, ["- expired"]⟩,
  ⟨"101", "School F…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"103", "Regulati…", true, ["- rev. 192…"]⟩,
  ⟨"104", "Parliame…", true, ["- expired"]⟩,
  ⟨"105", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"106", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"107", "Docks Re…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Contribu…", true, ["- spent"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "National…", true, ["- rev. 192…"]⟩,
  ⟨"111", "Audit an…", false, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "National…", true, ["- spent"]⟩,
  ⟨"115", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"116", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Public S…", true, ["- rev. 193…"]⟩,
  ⟨"12", "Agricult…", true, ["- spent"]⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Horse Br…", true, ["- spent"]⟩,
  ⟨"122", "Horse Br…", true, ["- spent"]⟩,
  ⟨"123", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"16", "Poisons,…", false, []⟩,
  ⟨"17", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"2", "Factory …", true, ["- spent"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"21", "Civil Bi…", true, ["- spent"]⟩,
  ⟨"22", "Parliame…", true, ["- expired"]⟩,
  ⟨"23", "Civil Se…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .noClassifiedEnding, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .local, .spent, .spent, .spent, .local, .local, .local, .noClassifiedEnding, .revocationRecorded, .local, .local, .spent, .local, .spent, .expired, .revocationRecorded] := by decide +kernel

