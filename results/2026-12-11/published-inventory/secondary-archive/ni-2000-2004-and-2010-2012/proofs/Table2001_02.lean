import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Resident…", false, []⟩,
  ⟨"186", "Restrict…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Prohibit…", false, []⟩,
  ⟨"188", "Seed Pot…", true, ["- rev. 201…"]⟩,
  ⟨"189", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"19", "Child Su…", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5A …", "Reg. 7 r…", "Reg. 9 a…", "Reg. 9A …", "Reg. 9B …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 23A…", "Reg. 24 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Reg. 33 …"]⟩,
  ⟨"190", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"191", "Loading …", false, []⟩,
  ⟨"192", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"193", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"196", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Child Su…", false, []⟩,
  ⟨"198", "Motor Ha…", true, ["- rev. 200…"]⟩,
  ⟨"199", "Slaughte…", false, ["- rev. wit…"]⟩,
  ⟨"2", "General …", false, []⟩,
  ⟨"20", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"200", "Route U3…", false, []⟩,
  ⟨"201", "Route A2…", false, []⟩,
  ⟨"202", "Non-auto…", false, []⟩,
  ⟨"203", "Road Rac…", true, []⟩,
  ⟨"204", "Import a…", true, ["- rev. 200…"]⟩,
  ⟨"205", "Health a…", false, []⟩,
  ⟨"206", "Traffic …", false, []⟩,
  ⟨"207", "Abbey St…", false, []⟩,
  ⟨"208", "Code of …", false, []⟩,
  ⟨"209", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"21", "Child Su…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"210", "Bovines …", true, ["- rev. 200…"]⟩,
  ⟨"211", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"212", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"213", "Housing …", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 10A…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Sch. am.…"]⟩,
  ⟨"214", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"215", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"216", "Discreti…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"217", "Medical …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"218", "General …", true, ["- rev. 200…"]⟩,
  ⟨"219", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"22", "Social S…", false, []⟩,
  ⟨"220", "Cumberla…", false, []⟩,
  ⟨"221", "Prison a…", false, []⟩,
  ⟨"222", "Pharmace…", false, []⟩,
  ⟨"223", "Communit…", false, []⟩,
  ⟨"224", "Route B1…", false, []⟩,
  ⟨"225", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"226", "Gelatine…", true, ["- rev. 200…"]⟩,
  ⟨"227", "Income S…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Seed Pot…", false, []⟩,
  ⟨"229", "Departme…", false, []⟩,
  ⟨"23", "Social S…", false, ["Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"230", "Cycle La…", false, ["- rev. 200…"]⟩,
  ⟨"231", "Bus Lane…", false, ["- rev. 200…"]⟩,
  ⟨"232", "One-Way …", false, []⟩,
  ⟨"233", "Traffic …", false, []⟩,
  ⟨"234", "Road Rac…", true, []⟩,
  ⟨"235", "Road Rac…", true, []⟩,
  ⟨"236", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"237", "Compulso…", false, []⟩,
  ⟨"238", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"239", "Import a…", true, ["- rev. 200…"]⟩,
  ⟨"24", "Child Su…", false, []⟩
]
private def catalogueNumbers : List String := ["185", "186", "188", "19", "196", "197", "198", "199", "2", "20", "202", "204", "205", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "222", "223", "225", "226", "227", "228", "229", "23", "236", "237", "238", "239", "24"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
