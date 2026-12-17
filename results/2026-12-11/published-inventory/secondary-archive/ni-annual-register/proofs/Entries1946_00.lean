import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local Au…", true, ["- spent"]⟩,
  ⟨"100", "Domestic…", true, ["- rev. 194…"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "National…", true, ["- spent"]⟩,
  ⟨"103", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"104", "Sanitary…", true, ["- spent"]⟩,
  ⟨"105", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"106", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"108", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"109", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"11", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"110", "Road Veh…", true, ["- spent"]⟩,
  ⟨"111", "Cylinder…", true, ["- spent"]⟩,
  ⟨"112", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"115", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"116", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"117", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "King's S…", true, ["- expired"]⟩,
  ⟨"120", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"121", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"122", "National…", true, ["- spent"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Factorie…", false, ["Preamble…", "Am. - 19…", "Regs. 1,…", "Regs. 3,…"]⟩,
  ⟨"125", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Readymad…", true, ["- rev. 194…"]⟩,
  ⟨"127", "Unemploy…", true, ["- spent"]⟩,
  ⟨"128", "Coal Sup…", true, ["- rev. 194…"]⟩,
  ⟨"129", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"13", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"130", "Pre-cast…", true, ["- expired"]⟩,
  ⟨"131", "Potato M…", true, ["- rev. 196…"]⟩,
  ⟨"132", "Retail B…", true, ["- spent"]⟩,
  ⟨"133", "Shirt Ma…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Laundry …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .local, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent] := by decide +kernel

