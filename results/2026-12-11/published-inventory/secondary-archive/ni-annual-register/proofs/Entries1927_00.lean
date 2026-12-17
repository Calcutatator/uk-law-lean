import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Agricult…", true, ["- spent"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"106", "Excheque…", false, []⟩,
  ⟨"107", "Prisons,…", true, ["- spent"]⟩,
  ⟨"108", "Prisons,…", true, ["- spent"]⟩,
  ⟨"109", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Petty Se…", true, ["- spent"]⟩,
  ⟨"111", "Petty Se…", true, ["- spent"]⟩,
  ⟨"112", "Petty Se…", true, ["- spent"]⟩,
  ⟨"113", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Contribu…", true, ["- spent"]⟩,
  ⟨"118", "Parliame…", true, ["- expired"]⟩,
  ⟨"119", "Parliame…", true, ["- expired"]⟩,
  ⟨"12", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"120", "Collecti…", false, ["Am. - 19…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"124", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"127", "Dangerou…", true, ["- spent"]⟩,
  ⟨"128", "Bakehous…", true, ["- rev. 196…"]⟩,
  ⟨"129", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Malone T…", true, ["- rev. 192…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"133", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"134", "Technica…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .spent, .local, .local, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .local, .spent, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .spent, .expired, .expired, .revocationRecorded, .noClassifiedEnding, .local, .local, .spent, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

