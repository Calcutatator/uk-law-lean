import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Waste of…", true, ["- rev. 195…"]⟩,
  ⟨"102", "Intoxica…", true, ["- expired"]⟩,
  ⟨"103", "National…", true, ["- spent"]⟩,
  ⟨"104", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"105", "Fire Pre…", true, ["- expired"]⟩,
  ⟨"106", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"107", "Civil En…", true, ["- rev. 194…"]⟩,
  ⟨"108", "Emergenc…", true, ["- expired"]⟩,
  ⟨"109", "Road Tra…", true, ["- spent"]⟩,
  ⟨"11", "Unemploy…", true, ["- spent"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "National…", true, ["- spent"]⟩,
  ⟨"112", "National…", true, ["- spent"]⟩,
  ⟨"113", "Unemploy…", true, ["- expired"]⟩,
  ⟨"114", "Waste of…", true, ["- rev. 194…"]⟩,
  ⟨"115", "Excheque…", true, ["- rev. 194…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Factorie…", false, []⟩,
  ⟨"12", "King's S…", true, ["- expired"]⟩,
  ⟨"120", "Unemploy…", true, ["- spent"]⟩,
  ⟨"121", "National…", true, ["- spent"]⟩,
  ⟨"122", "Parliame…", true, ["- expired"]⟩,
  ⟨"123", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"124", "Preparat…", true, ["- rev. 194…"]⟩,
  ⟨"125", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Poisons …", true, ["- spent"]⟩,
  ⟨"127", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"128", "Explosiv…", false, ["Am. - 19…"]⟩,
  ⟨"129", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"131", "Laundry …", true, ["- expired"]⟩,
  ⟨"132", "Contribu…", true, ["- spent"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "National…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .revocationRecorded, .expired, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .local, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .noClassifiedEnding, .expired, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded] := by decide +kernel

