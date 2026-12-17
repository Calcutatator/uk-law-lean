import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Firemen'…", true, ["- rev. 197…"]⟩,
  ⟨"10", "National…", true, ["- spent"]⟩,
  ⟨"100", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"101", "Health S…", false, ["Reg. 9 r…"]⟩,
  ⟨"102", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"103", "Chief El…", false, []⟩,
  ⟨"104", "Friendly…", false, []⟩,
  ⟨"105", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"106", "Pigs (Fe…", false, []⟩,
  ⟨"107", "Fire Ser…", false, []⟩,
  ⟨"108", "Firemen'…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "National…", true, ["- rev. 197…"]⟩,
  ⟨"110", "Training…", false, []⟩,
  ⟨"111", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Civil Au…", false, []⟩,
  ⟨"114", "NI Joint…", false, []⟩,
  ⟨"115", "Motor Cy…", true, ["- rev. 197…"]⟩,
  ⟨"116", "Drainage…", false, []⟩,
  ⟨"117", "Police A…", true, ["- rev. 199…"]⟩,
  ⟨"118", "National…", true, ["- spent"]⟩,
  ⟨"119", "Industri…", false, []⟩,
  ⟨"12", "Petty Se…", false, []⟩,
  ⟨"120", "Industri…", false, []⟩,
  ⟨"121", "Industri…", false, []⟩,
  ⟨"122", "Electora…", false, ["Am. - 19…"]⟩,
  ⟨"123", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"124", "Lough Er…", true, ["- rev. 197…"]⟩,
  ⟨"125", "County C…", false, []⟩,
  ⟨"126", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"127", "Electora…", false, []⟩,
  ⟨"128", "Ministri…", false, []⟩,
  ⟨"129", "Transfer…", false, []⟩,
  ⟨"13", "Health a…", false, []⟩,
  ⟨"130", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"131", "Nurses (…", false, ["Am. - 19…"]⟩,
  ⟨"132", "Midwives…", false, []⟩,
  ⟨"133", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"134", "Foyle Ar…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

