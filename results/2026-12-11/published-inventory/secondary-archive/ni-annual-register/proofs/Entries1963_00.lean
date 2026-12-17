import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Fertilis…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Distress…", true, ["- spent"]⟩,
  ⟨"100", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"101", "Cattle (…", true, ["- supersed…"]⟩,
  ⟨"102", "Silage P…", true, ["- supersed…"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"105", "Cattle H…", true, ["- supersed…"]⟩,
  ⟨"106", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Foyle Ar…", false, []⟩,
  ⟨"108", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "County C…", false, []⟩,
  ⟨"111", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"112", "School H…", true, ["- spent"]⟩,
  ⟨"113", "Health S…", true, ["- spent"]⟩,
  ⟨"114", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Transpor…", true, ["- spent"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"119", "Colerain…", true, ["- spent"]⟩,
  ⟨"12", "Importat…", true, ["- expired"]⟩,
  ⟨"120", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Roads (S…", false, ["Am.- 196…"]⟩,
  ⟨"123", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"124", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"125", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"128", "Atrophic…", true, ["- rev. SI …"]⟩,
  ⟨"129", "Construc…", false, []⟩,
  ⟨"13", "Ionising…", false, []⟩,
  ⟨"130", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Construc…", false, ["- rev. wit…"]⟩,
  ⟨"132", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Supreme …", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .spent, .expired, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

