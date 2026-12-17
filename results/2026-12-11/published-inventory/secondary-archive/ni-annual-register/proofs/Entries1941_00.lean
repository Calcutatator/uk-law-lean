import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Temporar…", true, []⟩,
  ⟨"101", "Fire Pre…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Factorie…", true, ["- spent"]⟩,
  ⟨"103", "Feeding …", true, ["- spent"]⟩,
  ⟨"104", "Feeding …", true, ["- expired"]⟩,
  ⟨"105", "Storage …", true, ["- expired"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Live Sto…", true, ["- rev. 195…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Electric…", true, ["- spent"]⟩,
  ⟨"110", "Control …", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Blind Pe…", true, ["- spent"]⟩,
  ⟨"113", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"114", "Temporar…", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Feeding …", true, ["- expired"]⟩,
  ⟨"117", "Bricks a…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Unemploy…", true, ["- spent"]⟩,
  ⟨"119", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"12", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"120", "Electric…", true, ["- spent"]⟩,
  ⟨"121", "Essentia…", true, ["- rev. 194…"]⟩,
  ⟨"122", "Restrict…", true, ["- spent"]⟩,
  ⟨"123", "Temporar…", true, []⟩,
  ⟨"124", "Police (…", true, ["- rev. 194…"]⟩,
  ⟨"125", "Exercise…", true, ["- rev. 194…"]⟩,
  ⟨"126", "Intoxica…", true, ["- expired"]⟩,
  ⟨"127", "Lifting …", true, ["- expired"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Bacon In…", true, ["- spent"]⟩,
  ⟨"13", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Police (…", true, ["- rev.1945…"]⟩,
  ⟨"132", "Civil De…", true, ["- susp by …"]⟩,
  ⟨"133", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Workmen'…", false, ["Am. - 19…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .spent, .expired, .expired, .local, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .local, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .expired, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .expired, .local, .spent, .revocationRecorded, .local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

