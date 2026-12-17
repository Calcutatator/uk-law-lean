import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "National…", true, ["- spent"]⟩,
  ⟨"10", "Game Pre…", true, ["- expired"]⟩,
  ⟨"100", "Road Tra…", false, []⟩,
  ⟨"101", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Notice o…", true, ["- rev. 198…"]⟩,
  ⟨"103", "Notice o…", true, ["- rev. 197…"]⟩,
  ⟨"104", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Agricult…", true, ["- spent"]⟩,
  ⟨"107", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Potato R…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Game Pre…", true, ["- expired"]⟩,
  ⟨"11", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"110", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"111", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"112", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"113", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"114", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Magistra…", false, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Game Pre…", true, ["- expired"]⟩,
  ⟨"118", "Petty Se…", true, ["- spent"]⟩,
  ⟨"119", "Electora…", true, ["- spent"]⟩,
  ⟨"12", "Local", false, []⟩,
  ⟨"120", "National…", true, ["- rev. 197…"]⟩,
  ⟨"121", "National…", true, ["- rev. 196…"]⟩,
  ⟨"122", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"123", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"124", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"125", "National…", true, ["- spent"]⟩,
  ⟨"126", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"127", "Pig Prod…", true, ["- rev. 196…"]⟩,
  ⟨"128", "Health a…", true, ["- spent"]⟩,
  ⟨"129", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"13", "Stock Tr…", false, ["- rev. 196…"]⟩,
  ⟨"130", "Protecti…", false, []⟩,
  ⟨"131", "Protecti…", false, []⟩,
  ⟨"132", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"133", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"134", "Road Hau…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .expired, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

