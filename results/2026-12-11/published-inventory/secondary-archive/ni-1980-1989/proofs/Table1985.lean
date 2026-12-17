import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"10", "Railways…", true, ["- rev. 198…"]⟩,
  ⟨"100", "Road Rac…", true, []⟩,
  ⟨"101", "Foyle Ar…", false, []⟩,
  ⟨"102", "County C…", false, []⟩,
  ⟨"103", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"104", "Prohibit…", true, ["- spent"]⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"107", "Roads (S…", false, ["Sch. ite…"]⟩,
  ⟨"108", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"109", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"11", "Agricult…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 5 a…", "Sch. Pts…", "Sch. Pt.…"]⟩,
  ⟨"110", "Industri…", false, []⟩,
  ⟨"111", "Births, …", true, ["- rev. 198…"]⟩,
  ⟨"112", "Control …", true, ["- spent"]⟩,
  ⟨"113", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Motor Ha…", false, []⟩,
  ⟨"115", "Road Rac…", true, []⟩,
  ⟨"116", "Road Rac…", true, []⟩,
  ⟨"117", "Knocknag…", false, []⟩,
  ⟨"118", "Lancaste…", false, []⟩,
  ⟨"119", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"12", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Natural …", true, ["- rev. 199…"]⟩,
  ⟨"121", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"122", "Road Rac…", true, []⟩,
  ⟨"123", "Public S…", false, ["Regs. ex…", "Pt. 6 in…", "Reg. 3 a…", "Reg. 4A …", "Reg. 5 r…", "Reg. 6 s…", "Reg. 6 a…", "Reg. 6 r…", "Reg 7 am…", "Reg. 7 r…", "Reg. 7 s…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Regs. 35…", "Reg. 47 …", "Reg. 48 …", "Reg. 50,…", "Reg. 50 …", "Reg. 54 …", "Regs. 57…", "Regs. 61…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 s…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 7 s…", "Sch. 7 a…", "Sch. 8 r…", "Sch. 9 a…", "Sch. 9 r…", "Sch. 10 …"]⟩,
  ⟨"124", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"125", "Companie…", false, []⟩,
  ⟨"126", "Bankrupt…", false, []⟩,
  ⟨"127", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"128", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Building…", false, []⟩,
  ⟨"13", "Register…", false, []⟩,
  ⟨"130", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"131", "General …", true, ["- rev. 199…"]⟩,
  ⟨"132", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"134", "Roads (T…", true, []⟩,
  ⟨"135", "General …", true, ["- rev. 199…"]⟩,
  ⟨"136", "Fire Ser…", false, []⟩,
  ⟨"137", "Fire Ser…", false, []⟩,
  ⟨"138", "Fire Ser…", false, ["Art. 2 s…"]⟩,
  ⟨"139", "Milk Rec…", true, ["- spent"]⟩,
  ⟨"14", "Road Tra…", true, ["- rev. SI …"]⟩,
  ⟨"140", "Off-Stre…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "119", "12", "120", "121", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "135", "136", "137", "138", "139", "14", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
