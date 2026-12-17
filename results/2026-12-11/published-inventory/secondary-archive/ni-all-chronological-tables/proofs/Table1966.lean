import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"134", "Legal Ai…", false, []⟩,
  ⟨"135", "Sunday B…", false, ["- expired"]⟩,
  ⟨"136", "Local", false, []⟩,
  ⟨"137", "Roads (S…", false, ["Am.- 197…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"138", "Health S…", false, ["- rev. 197…"]⟩,
  ⟨"139", "Health S…", false, ["- rev. 197…"]⟩,
  ⟨"14", "National…", true, ["- rev. 197…"]⟩,
  ⟨"140", "5% Ulste…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "123", "124", "125", "128", "13", "130", "131", "132", "133", "134", "137", "138", "139", "14", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
