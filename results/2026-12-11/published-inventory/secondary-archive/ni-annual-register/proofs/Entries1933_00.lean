import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Moneylen…", true, ["- spent"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"105", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"106", "Poultry …", true, ["- rev. 194…"]⟩,
  ⟨"107", "National…", true, ["- rev. 193…"]⟩,
  ⟨"108", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"109", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"11", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"110", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"111", "National…", true, ["- rev. 193…"]⟩,
  ⟨"112", "Stormont…", false, ["Am. and …", "Am. - 19…"]⟩,
  ⟨"113", "Unemploy…", true, ["- spent"]⟩,
  ⟨"114", "Importat…", true, ["- rev. 194…"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"117", "Moneylen…", true, []⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Ulster S…", true, ["- rev. 193…"]⟩,
  ⟨"120", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Sanitary…", true, ["- rev. 194…"]⟩,
  ⟨"122", "Sea-fish…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Local Go…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Housing …", true, ["- spent"]⟩,
  ⟨"127", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"128", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"129", "Administ…", true, ["- spent"]⟩,
  ⟨"13", "Fisherie…", true, ["- rev. 196…"]⟩,
  ⟨"130", "Contribu…", true, ["- spent"]⟩,
  ⟨"131", "Parliame…", true, ["- spent"]⟩,
  ⟨"132", "National…", true, ["- rev. 193…"]⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .local] := by decide +kernel

