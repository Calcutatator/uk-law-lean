import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Horse Br…", true, ["- rev. 196…"]⟩,
  ⟨"10", "National…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Movement…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Public S…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Motorway…", false, ["- re-enact…"]⟩,
  ⟨"106", "Motor Ve…", false, []⟩,
  ⟨"107", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Heating,…", true, ["- rev. 197…"]⟩,
  ⟨"109", "External…", true, ["- rev. 196…"]⟩,
  ⟨"11", "Ulster M…", false, []⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Subsidy …", false, ["Am. - 19…"]⟩,
  ⟨"112", "Sunday B…", true, ["- expired"]⟩,
  ⟨"113", "National…", true, ["- rev. 197…"]⟩,
  ⟨"114", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Parliame…", true, ["- spent"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"122", "Electora…", true, ["- spent"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Ionising…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"126", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"128", "Youth Em…", true, ["- rev. 196…"]⟩,
  ⟨"129", "Youth Em…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Youth Em…", true, ["- spent"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Petty Se…", true, ["- spent"]⟩,
  ⟨"133", "Housing …", true, ["- spent"]⟩,
  ⟨"134", "Marketin…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .local, .spent, .spent, .spent] := by decide +kernel

