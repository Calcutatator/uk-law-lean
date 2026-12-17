import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"10", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"100", "National…", true, ["- rev. 196…"]⟩,
  ⟨"101", "National…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Sunday B…", true, ["- expired"]⟩,
  ⟨"103", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"104", "School P…", true, ["- rev. 196…"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"109", "Schedule…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"110", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"111", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Marketin…", true, ["- expired"]⟩,
  ⟨"114", "National…", true, ["- rev. 196…"]⟩,
  ⟨"115", "National…", true, ["- rev. 197…"]⟩,
  ⟨"116", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"117", "Game Pre…", true, ["- expired"]⟩,
  ⟨"118", "National…", true, ["- rev. 197…"]⟩,
  ⟨"119", "National…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"121", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"122", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"123", "National…", true, ["- spent"]⟩,
  ⟨"124", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"125", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"13", "Royal Ul…", false, []⟩,
  ⟨"130", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"131", "Petty Se…", true, ["- spent"]⟩,
  ⟨"132", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"133", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Health S…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

