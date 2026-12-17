import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Prosecut…", true, ["- spent"]⟩,
  ⟨"101", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"102", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"103", "Milk and…", true, ["- spent"]⟩,
  ⟨"104", "National…", true, ["- rev. 193…"]⟩,
  ⟨"105", "Railways…", true, ["- rev. 198…"]⟩,
  ⟨"106", "County O…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"109", "Motor Ca…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Land Law…", true, ["Am. - 19…"]⟩,
  ⟨"110", "Certific…", true, ["- rev. 193…"]⟩,
  ⟨"111", "Certific…", true, ["- rev. 193…"]⟩,
  ⟨"112", "Census o…", true, ["- expired"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Milk and…", true, ["- spent"]⟩,
  ⟨"115", "Statutor…", true, ["- spent"]⟩,
  ⟨"116", "St. Mary…", true, ["- spent"]⟩,
  ⟨"117", "Local Go…", true, ["- spent"]⟩,
  ⟨"118", "Contribu…", true, ["- spent"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Local Co…", true, ["- spent"]⟩,
  ⟨"120", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"122", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"124", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"125", "Unemploy…", true, ["- rev.1936…"]⟩,
  ⟨"126", "Unemploy…", true, ["- spent"]⟩,
  ⟨"127", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "National…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Local Co…", true, ["- spent"]⟩,
  ⟨"130", "Moneylen…", true, ["- rev. 196…"]⟩,
  ⟨"131", "Unemploy…", true, ["- rev.1936…"]⟩,
  ⟨"14", "Local Co…", true, ["- spent"]⟩,
  ⟨"15", "Marketin…", true, ["- spent"]⟩,
  ⟨"16", "Marketin…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .local, .spent, .spent, .spent, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .italicWithoutClassifiedEnding, .spent, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .noClassifiedEnding] := by decide +kernel

