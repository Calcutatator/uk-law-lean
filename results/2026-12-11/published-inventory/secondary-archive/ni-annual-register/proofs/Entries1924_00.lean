import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Street C…", true, ["- rev. 192…"]⟩,
  ⟨"10", "Public B…", true, ["- spent"]⟩,
  ⟨"100", "National…", true, ["- rev. 192…"]⟩,
  ⟨"101", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"102", "No Detai…", true, []⟩,
  ⟨"103", "Industri…", true, ["- spent"]⟩,
  ⟨"104", "Unemploy…", true, ["- spent"]⟩,
  ⟨"105", "Unemploy…", true, ["- spent"]⟩,
  ⟨"106", "Housing …", true, ["- rev. 192…"]⟩,
  ⟨"107", "Petty Se…", true, ["- rev. 192…"]⟩,
  ⟨"108", "Prisons …", true, ["- rev. 192…"]⟩,
  ⟨"109", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"11", "Insuranc…", true, ["- rev. 192…"]⟩,
  ⟨"110", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Black Sc…", true, ["- rev. 192…"]⟩,
  ⟨"112", "Colorado…", true, ["- rev. 193…"]⟩,
  ⟨"113", "Labourer…", true, ["- spent"]⟩,
  ⟨"114", "County I…", true, ["- spent"]⟩,
  ⟨"115", "Irish Sa…", false, []⟩,
  ⟨"116", "Labourer…", true, ["- spent"]⟩,
  ⟨"117TO177", "Local", true, []⟩,
  ⟨"12", "Grants t…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"14", "No Detai…", true, []⟩,
  ⟨"15", "Rates of…", true, ["- rev. 192…"]⟩,
  ⟨"16", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"17", "Public B…", true, ["- spent"]⟩,
  ⟨"18", "Intoxica…", true, ["- spent"]⟩,
  ⟨"19", "Educatio…", true, ["- expired"]⟩,
  ⟨"2", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"20", "County S…", true, ["- rev. 192…"]⟩,
  ⟨"21", "National…", true, ["- expired"]⟩,
  ⟨"22", "Poor Law…", true, ["- expired"]⟩,
  ⟨"23", "Night Em…", true, ["- rev. 193…"]⟩,
  ⟨"24", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"25", "No Detai…", true, []⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "No Detai…", true, []⟩,
  ⟨"28", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"29", "Workmen'…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .spent, .local, .spent, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

