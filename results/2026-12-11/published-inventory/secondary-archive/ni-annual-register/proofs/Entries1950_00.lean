import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"100", "Children…", true, ["- spent"]⟩,
  ⟨"101", "Feeding …", true, ["- spent"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"104", "Further …", true, ["- rev. 195…"]⟩,
  ⟨"105", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"106", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Joint Nu…", true, ["- rev. 195…"]⟩,
  ⟨"11", "National…", true, ["- rev. 197…"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "National…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Lough an…", true, ["- spent"]⟩,
  ⟨"113", "Transfer…", true, ["- spent"]⟩,
  ⟨"114", "Transfer…", true, ["- spent"]⟩,
  ⟨"115", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Dry Clea…", true, ["- rev. 200…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Adoption…", true, ["- rev. 195…"]⟩,
  ⟨"124", "National…", true, ["- rev. 197…"]⟩,
  ⟨"125", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Grammar …", true, ["- spent"]⟩,
  ⟨"127", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"128", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"129", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"131", "National…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"133", "Amdt. of…", true, ["- spent"]⟩,
  ⟨"134", "Livestoc…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

