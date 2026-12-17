import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "New Indu…", true, ["- spent"]⟩,
  ⟨"100", "Bacon In…", true, ["- spent"]⟩,
  ⟨"101", "Bacon In…", true, ["- spent"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Intoxica…", true, ["- expired"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Re-Housi…", true, ["- spent"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Exportat…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"110", "Potato M…", true, ["- rev. 194…"]⟩,
  ⟨"111", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"112", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"113", "Bacon In…", true, ["- spent"]⟩,
  ⟨"114", "Bacon In…", true, ["- rev. 193…"]⟩,
  ⟨"115", "Bacon In…", true, ["- spent"]⟩,
  ⟨"116", "Milk (Gr…", true, ["- expired"]⟩,
  ⟨"117", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"118", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "County C…", true, ["- spent"]⟩,
  ⟨"120", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Bacon In…", true, ["- spent"]⟩,
  ⟨"122", "Teachers…", true, ["- spent"]⟩,
  ⟨"123", "Teachers…", true, ["- spent"]⟩,
  ⟨"124", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Civil De…", true, ["- rev. 194…"]⟩,
  ⟨"126", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"127", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"128", "National…", true, ["- spent"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Hackney …", true, ["- rev. 197…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Butter a…", true, ["- spent"]⟩,
  ⟨"133", "Governme…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Pigs Mar…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .spent, .spent, .local, .expired, .local, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .expired, .spent, .spent, .local, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .local, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

