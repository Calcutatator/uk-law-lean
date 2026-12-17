import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Unemploy…", true, ["- spent"]⟩,
  ⟨"101", "Unemploy…", true, ["- spent"]⟩,
  ⟨"102", "Teachers…", true, ["- spent"]⟩,
  ⟨"103", "Teachers…", true, ["- spent"]⟩,
  ⟨"104", "Teachers…", true, ["- spent"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Unemploy…", true, ["- spent"]⟩,
  ⟨"108", "Tillage …", true, ["- spent"]⟩,
  ⟨"109", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Parliame…", false, ["- expired"]⟩,
  ⟨"111", "Local", false, []⟩,
  ⟨"112", "Trade Bo…", false, ["- spent"]⟩,
  ⟨"113", "National…", false, ["- spent"]⟩,
  ⟨"114", "Petty Se…", false, ["- rev. 194…"]⟩,
  ⟨"115", "Prisons:…", false, ["- rev. 194…"]⟩,
  ⟨"116", "Petty Se…", false, ["- spent"]⟩,
  ⟨"117", "Local", false, []⟩,
  ⟨"118", "Workmen'…", false, ["Am. - 19…"]⟩,
  ⟨"119", "Agricult…", false, []⟩,
  ⟨"12", "Belfast …", true, ["- rev. 195…"]⟩,
  ⟨"120", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"121", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Road Veh…", true, ["- expired"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .local, .local, .spent, .spent, .revocationRecorded, .local, .expired, .local, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .local, .local, .local, .local, .local, .local, .expired, .local, .local, .local, .local, .local] := by decide +kernel

