import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"100", "Governme…", true, ["- spent"]⟩,
  ⟨"101", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Local Au…", true, ["- spent"]⟩,
  ⟨"103", "Potato R…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"105", "Emergenc…", true, ["- spent"]⟩,
  ⟨"106", "Road Veh…", true, ["- spent"]⟩,
  ⟨"107", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Disabled…", false, ["Am. - 19…"]⟩,
  ⟨"109", "Disabled…", false, []⟩,
  ⟨"11", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"110", "Planning…", true, ["- spent"]⟩,
  ⟨"111", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"112", "Disabled…", false, []⟩,
  ⟨"113", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Unemploy…", true, ["- spent"]⟩,
  ⟨"115", "Unemploy…", true, ["- spent"]⟩,
  ⟨"116", "Safe Mil…", true, ["- spent"]⟩,
  ⟨"117", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"120", "Tillage …", true, ["- expired"]⟩,
  ⟨"121", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"122", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Bacon In…", true, ["- expired"]⟩,
  ⟨"124", "Horticul…", true, ["- spent"]⟩,
  ⟨"125", "Exported…", true, ["- expired"]⟩,
  ⟨"126", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"127", "Factorie…", false, []⟩,
  ⟨"128", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"129", "Preventi…", true, ["- spent"]⟩,
  ⟨"13", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"130", "Preventi…", false, ["Am. - 19…"]⟩,
  ⟨"131", "Factorie…", true, ["- spent"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Motor Ca…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .expired, .revocationRecorded, .expired, .spent, .expired, .expired, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .spent, .local, .local, .spent] := by decide +kernel

