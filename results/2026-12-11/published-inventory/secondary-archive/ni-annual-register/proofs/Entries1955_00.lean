import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Licensin…", true, ["- spent"]⟩,
  ⟨"100", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"101", "National…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Training…", true, ["- spent"]⟩,
  ⟨"103", "Acreage …", true, ["- spent"]⟩,
  ⟨"104", "Superann…", true, ["- spent"]⟩,
  ⟨"105", "Housing …", true, ["- expired"]⟩,
  ⟨"106", "Housing …", true, ["- spent"]⟩,
  ⟨"107", "Prison (…", true, ["- spent"]⟩,
  ⟨"108", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"109", "Public H…", true, ["- spent"]⟩,
  ⟨"11", "Club Dut…", false, []⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"112", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"113", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"114", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"115", "Royal Ul…", false, []⟩,
  ⟨"116", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"117", "National…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Headage …", true, ["- expired"]⟩,
  ⟨"119", "Scorage …", true, ["- expired"]⟩,
  ⟨"12", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"120", "Silage P…", true, ["- expired"]⟩,
  ⟨"121", "Potato R…", true, ["- rev. 196…"]⟩,
  ⟨"122", "National…", true, ["- rev. 200…"]⟩,
  ⟨"123", "Scorage …", true, ["- expired"]⟩,
  ⟨"124", "Goods Ve…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"126", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"127", "Transpor…", true, ["- rev. 199…"]⟩,
  ⟨"128", "Road Veh…", false, []⟩,
  ⟨"129", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"13", "National…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"131", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"133", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

