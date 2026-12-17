import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "National…", true, ["- spent"]⟩,
  ⟨"100", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"101", "North Do…", true, ["- spent"]⟩,
  ⟨"102", "Governme…", true, ["- rev. 195…"]⟩,
  ⟨"103", "Training…", true, ["- rev. 194…"]⟩,
  ⟨"104", "Order de…", true, ["- spent"]⟩,
  ⟨"105", "Intoxica…", true, ["- expired"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Local", true, []⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"110", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"113", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Teachers…", true, ["- spent"]⟩,
  ⟨"115", "Teachers…", true, ["- spent"]⟩,
  ⟨"116", "Teachers…", true, ["- spent"]⟩,
  ⟨"117", "Public E…", true, ["- spent"]⟩,
  ⟨"118", "Dangerou…", true, ["- rev. 198…"]⟩,
  ⟨"119", "Housing …", true, ["- spent"]⟩,
  ⟨"12", "Factorie…", false, []⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Factorie…", false, ["Regs. 1,…"]⟩,
  ⟨"122", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Housing …", true, ["- spent"]⟩,
  ⟨"124", "Superann…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"126", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"127", "National…", true, ["- spent"]⟩,
  ⟨"128", "Lough Br…", true, ["- spent"]⟩,
  ⟨"129", "Illegiti…", true, ["- rev. 196…"]⟩,
  ⟨"13", "Family A…", true, ["- spent"]⟩,
  ⟨"130", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"131", "Public H…", true, ["- spent"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local, .local] := by decide +kernel

