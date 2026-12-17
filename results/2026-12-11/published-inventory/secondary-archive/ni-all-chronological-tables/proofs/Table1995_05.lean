import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"329", "Water (T…", false, []⟩,
  ⟨"33", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Road Rac…", true, []⟩,
  ⟨"331", "On-Stree…", false, []⟩,
  ⟨"332", "Disabled…", false, []⟩,
  ⟨"333", "Ballybri…", false, []⟩,
  ⟨"334", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"335", "Colebroo…", false, []⟩,
  ⟨"336", "Control …", false, []⟩,
  ⟨"337", "Back Str…", false, []⟩,
  ⟨"338", "Pneumoco…", false, []⟩,
  ⟨"339", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Fire Ser…", false, []⟩,
  ⟨"340", "Offshore…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 15 …", "Reg. 20 …", "Regs. 21…", "Sch. 1 i…", "Sch. 1A …", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 i…"]⟩,
  ⟨"341", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"342", "Employme…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Betting,…", false, ["Art. 3 r…", "Art. 4 r…", "Art. 5 r…", "Art. 7 r…", "Art. 8 r…", "Art. 10 …"]⟩,
  ⟨"344", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"345", "Offshore…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 17 …", "Reg. 19 …", "Reg. 22 …", "Regs. 22…", "Reg. 24 …", "Reg. 25 …", "Sch. 1 i…", "Sch.1 su…", "Sch. 2 r…"]⟩,
  ⟨"346", "Cushcape…", false, []⟩,
  ⟨"347", "Lough Na…", false, []⟩,
  ⟨"348", "Medicine…", false, []⟩,
  ⟨"349", "Springfi…", false, []⟩,
  ⟨"35", "Social S…", false, ["Regs. ex…", "Reg. 7 r…", "Reg. 11 …", "Reg. 13 …", "Reg. 17 …", "Reg. 17A…", "Reg. 17B…", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Regs. 24…", "Reg. 28 …", "Reg. 28A…", "Reg. 31 …", "Reg. 32 …"]⟩,
  ⟨"350", "Income S…", false, ["Reg. 2 r…"]⟩,
  ⟨"351", "Armagh a…", true, ["- rev. 200…"]⟩,
  ⟨"352", "One-Way …", false, []⟩,
  ⟨"353", "Hannahst…", true, ["- rev. 201…"]⟩,
  ⟨"354", "Trade Un…", false, []⟩,
  ⟨"355", "Route U1…", false, []⟩,
  ⟨"356", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Optional…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"36", "Route A2…", false, []⟩,
  ⟨"360", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Travelli…", true, ["- rev. 199…"]⟩,
  ⟨"362", "Local Go…", false, ["Sch. am.…"]⟩,
  ⟨"363", "Local Go…", false, []⟩,
  ⟨"364", "Local Go…", false, []⟩,
  ⟨"365", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"366", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"367", "Income-R…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 8 r…"]⟩,
  ⟨"368", "Diseases…", false, []⟩,
  ⟨"369", "Bovine L…", false, []⟩,
  ⟨"37", "Route C1…", false, []⟩,
  ⟨"370", "Bovine L…", false, ["Sch. am.…"]⟩,
  ⟨"371", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"372", "Plant Pr…", false, ["- rev. wit…"]⟩,
  ⟨"373", "Road Rac…", true, []⟩,
  ⟨"374", "Route DR…", false, []⟩,
  ⟨"375", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"376", "Mosley P…", false, []⟩,
  ⟨"377", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"378", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"379", "Mines Mi…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["33", "331", "332", "334", "336", "338", "339", "34", "340", "341", "342", "343", "344", "345", "35", "350", "351", "352", "354", "356", "357", "358", "359", "360", "361", "362", "363", "364", "365", "366", "367", "368", "369", "370", "371", "372", "375", "377", "378", "379"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
