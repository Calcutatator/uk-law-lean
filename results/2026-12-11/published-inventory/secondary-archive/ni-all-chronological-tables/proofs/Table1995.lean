import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"10", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Route UR…", false, []⟩,
  ⟨"101", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"102", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"103", "Agricult…", false, []⟩,
  ⟨"104", "Milk Mar…", false, []⟩,
  ⟨"105", "Spirit D…", false, []⟩,
  ⟨"106", "Fruit Ju…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Plastic …", true, ["- rev. 199…"]⟩,
  ⟨"108", "Road Rac…", true, []⟩,
  ⟨"109", "The Squa…", false, []⟩,
  ⟨"11", "Surface …", true, ["- rev. 199…"]⟩,
  ⟨"110", "Social S…", false, ["Sch. 2 r…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"111", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"112", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"115", "General …", true, ["- rev. 200…"]⟩,
  ⟨"116", "Organic …", false, ["Mod. - 1…", "Regs. 2,…", "Regs. 9,…", "Regs. 11…"]⟩,
  ⟨"117", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"118", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"12", "Urban Wa…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"121", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"122", "Batterie…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 s…", "Reg. 7 a…"]⟩,
  ⟨"123", "Public U…", true, ["- rev. 199…"]⟩,
  ⟨"124", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"125", "Road Rac…", true, []⟩,
  ⟨"126", "General …", true, ["- rev. 199…"]⟩,
  ⟨"127", "Castle S…", false, []⟩,
  ⟨"128", "Companie…", false, []⟩,
  ⟨"129", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"13", "Social S…", false, []⟩,
  ⟨"130", "Control …", false, []⟩,
  ⟨"131", "Stable L…", false, []⟩,
  ⟨"132", "Universi…", false, []⟩,
  ⟨"133", "Certific…", true, ["- rev. 199…"]⟩,
  ⟨"134", "Habitat …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Regs. 10…"]⟩,
  ⟨"135", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"136", "Bovine O…", false, []⟩,
  ⟨"137", "Royal Ul…", false, []⟩,
  ⟨"138", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"139", "Road Tra…", false, []⟩,
  ⟨"14", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"140", "Gordon S…", false, []⟩,
  ⟨"141", "Pig Prod…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "101", "102", "103", "104", "105", "106", "107", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "126", "128", "129", "13", "130", "133", "134", "135", "136", "137", "138", "139", "14", "141"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
