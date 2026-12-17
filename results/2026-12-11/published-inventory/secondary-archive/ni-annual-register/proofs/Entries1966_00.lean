import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Census O…", true, ["- spent"]⟩,
  ⟨"100", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"101", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Hire-Pur…", true, ["- rev. 196…"]⟩,
  ⟨"103", "Provisio…", false, []⟩,
  ⟨"104", "Workmen'…", false, []⟩,
  ⟨"105", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"106", "Emergenc…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Health A…", true, ["- spent"]⟩,
  ⟨"109", "National…", true, ["- spent"]⟩,
  ⟨"11", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"110", "Colleges…", true, ["- rev. 196…"]⟩,
  ⟨"111", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"112", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"113", "Local Au…", true, ["- spent"]⟩,
  ⟨"114", "National…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"116", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"117", "Cattle (…", true, ["- rev. 196…"]⟩,
  ⟨"118", "National…", true, ["- rev. 197…"]⟩,
  ⟨"119", "National…", true, ["- spent"]⟩,
  ⟨"12", "Horned C…", false, []⟩,
  ⟨"120", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"121", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"124", "Game Pre…", true, ["- expired"]⟩,
  ⟨"125", "Belfast …", true, ["- spent"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Local", true, ["- expired"]⟩,
  ⟨"128", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "National…", true, ["- spent"]⟩,
  ⟨"130", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"132", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"133", "National…", false, ["- spent"]⟩,
  ⟨"134", "Legal Ai…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .local, .expired, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel

