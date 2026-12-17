import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"187", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"188", "Planning…", false, []⟩,
  ⟨"189", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"19", "Road Veh…", false, []⟩,
  ⟨"190", "Control …", false, []⟩,
  ⟨"191", "State Pe…", false, ["Reg. 13 …", "Reg. 14 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 33 …", "Reg. 34 …"]⟩,
  ⟨"192", "Slaughte…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Surface …", false, []⟩,
  ⟨"195", "Social S…", false, ["Reg. 1 a…", "Reg. 2 m…", "Reg. 3 m…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Sch. 1 a…", "Sch. 1 m…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 m…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…"]⟩,
  ⟨"196", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Housing …", false, ["Reg. 1 r…", "Regs. 2,…", "Reg. 3 a…", "Reg. 3A …", "Regs. 4 …", "Reg. 6 a…", "Regs. 7,…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 r…", "Regs. 9,…", "Reg. 10 …", "Reg. 11 …", "Regs. 11…", "Reg. 12 …", "Reg. 13 …", "Regs. 13…", "Reg. 14 …", "Reg. 15 …", "Regs. 15…", "Reg. 16 …", "Regs. 17…", "Reg. 18 …", "Reg. 19 …", "Regs. 20…", "Reg. 22 …", "Reg. 26 …", "Reg. 53 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 P…", "Sch. 2A …", "Sch. 3A …", "Sch. 4 a…", "Sch. 4A …", "Schs. 5,…"]⟩,
  ⟨"198", "Cregagh …", false, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"20", "Livestoc…", false, []⟩,
  ⟨"200", "Health a…", false, []⟩,
  ⟨"201", "Carers a…", false, []⟩,
  ⟨"202", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"203", "Energy (…", false, []⟩,
  ⟨"204", "Welfare …", false, []⟩,
  ⟨"205", "General …", true, ["- rev. 200…"]⟩,
  ⟨"206", "Genetica…", false, []⟩,
  ⟨"207", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"208", "Radioact…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"209", "Environm…", false, []⟩,
  ⟨"21", "Livestoc…", true, ["- rev. 200…"]⟩,
  ⟨"210", "Large Co…", true, ["- rev. 201…"]⟩,
  ⟨"211", "State Pe…", false, []⟩,
  ⟨"212", "Tax Cred…", false, []⟩,
  ⟨"213", "Social S…", false, []⟩,
  ⟨"214", "Traffic …", false, []⟩,
  ⟨"215", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"216", "Route B3…", false, []⟩,
  ⟨"217", "Road Tra…", false, ["Reg. 6 a…"]⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"22", "Back Str…", false, []⟩,
  ⟨"220", "Employme…", false, []⟩,
  ⟨"221", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 i…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 i…"]⟩,
  ⟨"222", "Paternit…", false, ["Reg. 5 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 15 …"]⟩,
  ⟨"223", "Statutor…", false, ["Reg. 3 a…", "Reg. 5 a…"]⟩,
  ⟨"224", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"225", "Road Rac…", true, []⟩,
  ⟨"226", "Carers (…", false, []⟩,
  ⟨"227", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Main Str…", false, []⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["187", "188", "189", "19", "191", "192", "193", "194", "195", "196", "197", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "217", "219", "220", "221", "222", "223", "224", "226", "227", "231"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
