import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"181", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Pharmace…", false, []⟩,
  ⟨"183", "Social S…", false, ["Mod. - 2…"]⟩,
  ⟨"184", "Health a…", false, []⟩,
  ⟨"185", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Curricul…", false, []⟩,
  ⟨"188", "Educatio…", false, []⟩,
  ⟨"189", "Curricul…", true, ["- rev. 201…"]⟩,
  ⟨"19", "Licensin…", false, ["Sch. am.…"]⟩,
  ⟨"190", "General …", true, ["- rev. 199…"]⟩,
  ⟨"191", "Health a…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 s…"]⟩,
  ⟨"192", "Pensions…", false, ["Art. 4 a…"]⟩,
  ⟨"193", "Pipeline…", false, ["Reg. 2 a…", "Regs. 20…", "Regs. 25…", "Reg. 29 …", "Reg. 31 …", "Sch. 2 a…", "Sch. 6 r…"]⟩,
  ⟨"194", "Gas Safe…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Gas Safe…", false, ["Regs. 2 …", "Reg, 7 a…", "Regs. 9 …", "Sch. 1 a…"]⟩,
  ⟨"196", "Disabled…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"198", "On-Stree…", false, ["Sch. am.…"]⟩,
  ⟨"199", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Temporar…", true, []⟩,
  ⟨"20", "Licensin…", false, ["Sch. am.…", "Sch. For…"]⟩,
  ⟨"200", "Northern…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"201", "Control …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"202", "Road Rac…", true, []⟩,
  ⟨"203", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Social S…", false, []⟩,
  ⟨"205", "Urban Cl…", false, ["Art. 3 r…"]⟩,
  ⟨"206", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"207", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"208", "Road Rac…", true, []⟩,
  ⟨"209", "Railway …", false, []⟩,
  ⟨"21", "The Squa…", false, []⟩,
  ⟨"210", "Back Str…", false, []⟩,
  ⟨"211", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"212", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"213", "Infant F…", false, []⟩,
  ⟨"214", "Medicine…", false, []⟩,
  ⟨"215", "Street W…", false, []⟩,
  ⟨"216", "Route A2…", false, []⟩,
  ⟨"217", "Health a…", false, []⟩,
  ⟨"218", "Fresh Me…", true, ["- rev. 200…"]⟩,
  ⟨"219", "Road Rac…", true, []⟩,
  ⟨"22", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 10…", "Reg. 15 …"]⟩,
  ⟨"220", "Measurin…", false, []⟩,
  ⟨"221", "Newry an…", false, []⟩,
  ⟨"222", "Craigavo…", false, []⟩,
  ⟨"223", "Meetingh…", false, []⟩,
  ⟨"224", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"226", "Animals …", false, []⟩,
  ⟨"227", "Food Pre…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "197", "2", "20", "200", "201", "203", "204", "205", "206", "207", "211", "212", "213", "215", "217", "218", "22", "220", "221", "222", "224", "225", "226", "227"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
