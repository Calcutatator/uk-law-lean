import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"280", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"281", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"282", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"283", "Planning…", false, []⟩,
  ⟨"284", "Road Rac…", true, []⟩,
  ⟨"285", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"286", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Feeding …", false, ["Regs. 2 …", "Regs. 8,…"]⟩,
  ⟨"288", "Control …", false, []⟩,
  ⟨"289", "Medicine…", false, []⟩,
  ⟨"29", "State Pe…", false, []⟩,
  ⟨"290", "Prescrip…", false, []⟩,
  ⟨"291", "Medicine…", false, []⟩,
  ⟨"292", "Medicine…", false, []⟩,
  ⟨"293", "Prisoner…", false, ["Regs. 2,…", "Reg. 5 r…"]⟩,
  ⟨"294", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"295", "County C…", false, []⟩,
  ⟨"296", "Magistra…", false, []⟩,
  ⟨"297", "Bus Lane…", false, []⟩,
  ⟨"298", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"3", "Companie…", true, ["- rev. SI …"]⟩,
  ⟨"30", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"300", "Condense…", true, ["- rev. 201…"]⟩,
  ⟨"301", "Specifie…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"302", "Off-Stre…", false, []⟩,
  ⟨"303", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 9 a…", "Reg. 11 …", "Reg. 14 …", "Reg. 14A…", "Reg. 19A…", "Reg. 20 …", "Reg. 23 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3A …"]⟩,
  ⟨"304", "Goods Ve…", false, ["Reg. 3 s…", "Reg. 6 a…", "Reg. 11 …", "Reg. 13 …", "Reg. 16 …", "Reg. 21 …", "Reg. 22A…", "Reg. 23 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 s…", "Sch. 4 a…"]⟩,
  ⟨"305", "Fruit Ju…", true, ["- rev. 201…"]⟩,
  ⟨"306", "Feeding …", false, ["Rev. in …", "Reg. 5 r…", "Reg. 8 r…"]⟩,
  ⟨"307", "Criminal…", false, []⟩,
  ⟨"308", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Valuatio…", false, []⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Road Rac…", true, []⟩,
  ⟨"312", "State Pe…", false, ["Reg. 2 r…"]⟩,
  ⟨"313", "Cocoa an…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"314", "Misuse o…", false, []⟩,
  ⟨"315", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"316", "Pensions…", false, []⟩,
  ⟨"317", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"318", "Race Rel…", false, []⟩,
  ⟨"319", "Control …", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 11 …", "Reg. 12 …", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"32", "Magistra…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Health a…", false, []⟩,
  ⟨"321", "Castle S…", false, []⟩,
  ⟨"322", "Trunk Ro…", false, []⟩,
  ⟨"323", "Criminal…", false, ["Sch. cer…"]⟩,
  ⟨"324", "Misuse o…", false, []⟩,
  ⟨"325", "General …", false, []⟩,
  ⟨"326", "Off-Stre…", false, []⟩,
  ⟨"327", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"328", "Road Rac…", true, []⟩,
  ⟨"329", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Regs 2, …"]⟩,
  ⟨"33", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"330", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"331", "Trade Un…", true, ["- rev. 201…"]⟩,
  ⟨"332", "Employme…", false, []⟩,
  ⟨"333", "Markvill…", false, []⟩,
  ⟨"334", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"335", "Off-Stre…", false, []⟩,
  ⟨"336", "Industri…", false, []⟩
]
private def catalogueNumbers : List String := ["282", "283", "287", "288", "29", "293", "294", "295", "296", "298", "299", "3", "30", "300", "301", "303", "304", "305", "306", "307", "308", "31", "312", "313", "314", "316", "317", "318", "319", "32", "320", "323", "324", "325", "329", "33", "330", "331", "332", "336"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
