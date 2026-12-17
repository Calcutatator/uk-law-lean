import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"433", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"434", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"45", "Local Go…", false, []⟩,
  ⟨"46", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"48", "Fruit Ju…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"5", "Rules of…", false, []⟩,
  ⟨"50", "Companie…", false, []⟩,
  ⟨"51", "Companie…", false, []⟩,
  ⟨"52", "Companie…", false, []⟩,
  ⟨"53", "Not prin…", true, []⟩,
  ⟨"54", "Statutor…", false, ["- rev. wit…"]⟩,
  ⟨"55", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Midwives…", false, []⟩,
  ⟨"57", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"59", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"61", "Suppleme…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Sch. 1 a…", "Schs. 1A…", "Sch. 1A …", "Sch. 1AA…", "Sch. 1B …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"62", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Roads (T…", true, ["- rev. 198…"]⟩,
  ⟨"64", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"65", "Not prin…", true, []⟩,
  ⟨"66", "Prohibit…", false, []⟩,
  ⟨"67", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"71", "Sea-Fish…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Welfare …", false, []⟩,
  ⟨"73", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Grasslan…", true, ["- spent (s…"]⟩,
  ⟨"75", "Fisherie…", false, []⟩,
  ⟨"76", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Training…", false, []⟩,
  ⟨"78", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"80", "Industri…", false, []⟩,
  ⟨"81", "One-Way …", false, []⟩,
  ⟨"82", "Bus Lane…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Not prin…", true, []⟩,
  ⟨"86", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩
]
private def catalogueNumbers : List String := ["433", "434", "44", "45", "47", "48", "49", "5", "50", "51", "52", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "66", "67", "7", "70", "71", "72", "74", "75", "76", "77", "78", "8", "80", "81", "82", "83", "86"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
