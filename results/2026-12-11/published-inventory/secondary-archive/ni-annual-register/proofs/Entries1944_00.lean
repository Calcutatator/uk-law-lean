import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"100", "Corn, Fe…", true, ["- spent"]⟩,
  ⟨"101", "Local Go…", true, ["- spent"]⟩,
  ⟨"102", "Exported…", true, ["- expired"]⟩,
  ⟨"103", "Unemploy…", true, ["- spent"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Civil De…", true, ["- spent"]⟩,
  ⟨"106", "Civil De…", true, ["- spent"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Public E…", true, ["- rev 1949…"]⟩,
  ⟨"109", "Public E…", true, ["- rev 1949…"]⟩,
  ⟨"11", "Poisons …", true, ["- spent"]⟩,
  ⟨"110", "Coke Sup…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Ministri…", false, ["Am. - 19…"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"12", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"16", "Food (Fe…", true, ["- spent"]⟩,
  ⟨"17", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"23", "Binder T…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"27", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"3", "Scutch M…", true, ["- rev. 194…"]⟩,
  ⟨"30", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .spent, .expired, .spent, .local, .spent, .spent, .local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .local, .local, .spent, .local, .revocationRecorded, .local, .local, .local, .spent, .revocationRecorded, .local, .revocationRecorded, .expired, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .spent, .local, .expired, .revocationRecorded, .local] := by decide +kernel

