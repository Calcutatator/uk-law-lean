import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"296", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"297", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"298", "Fixed-te…", false, ["Reg. 7 a…", "Reg. 7A …", "Reg. 15 …", "Reg. 18 …"]⟩,
  ⟨"299", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"3", "Parking …", false, []⟩,
  ⟨"30", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"300", "Batterie…", false, []⟩,
  ⟨"301", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"302", "Biocidal…", true, ["- rev. 201…"]⟩,
  ⟨"303", "Control …", false, []⟩,
  ⟨"304", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"305", "One-Way …", false, []⟩,
  ⟨"306", "Malone P…", false, []⟩,
  ⟨"307", "Food (Fi…", true, ["- rev. 200…"]⟩,
  ⟨"308", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"309", "Measurin…", false, ["- rev. wit…"]⟩,
  ⟨"31", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Route U1…", false, []⟩,
  ⟨"311", "Health a…", false, []⟩,
  ⟨"312", "Issac's …", false, []⟩,
  ⟨"313", "Old Road…", false, []⟩,
  ⟨"314", "Hibernia…", false, []⟩,
  ⟨"315", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"316", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"317", "Employme…", false, []⟩,
  ⟨"318", "Clohanra…", false, []⟩,
  ⟨"319", "Justice …", false, []⟩,
  ⟨"32", "One-Way …", false, []⟩,
  ⟨"320", "Salaries…", false, ["- rev. 200…"]⟩,
  ⟨"321", "Deregula…", false, []⟩,
  ⟨"322", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"323", "Social S…", false, ["Sch. rev…"]⟩,
  ⟨"324", "Carnegie…", false, []⟩,
  ⟨"325", "Route U1…", false, []⟩,
  ⟨"326", "Route U3…", false, []⟩,
  ⟨"327", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"328", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"329", "T1 Belfa…", false, []⟩,
  ⟨"33", "Food and…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Trunk Ro…", false, []⟩,
  ⟨"331", "Water Su…", false, ["Reg. 25 …", "Reg. 32 …", "Reg. 36 …", "Reg. 37 …", "Sch. 5 r…"]⟩,
  ⟨"332", "Income S…", false, ["Reg. 3 r…"]⟩,
  ⟨"333", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"334", "Insolven…", false, []⟩,
  ⟨"335", "Beef Spe…", false, ["- rev. wit…"]⟩,
  ⟨"336", "Route B7…", false, []⟩,
  ⟨"337", "Cycle Tr…", false, []⟩,
  ⟨"338", "Cycle La…", false, []⟩,
  ⟨"339", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"340", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Supreme …", false, []⟩,
  ⟨"342", "County C…", false, []⟩,
  ⟨"343", "Magistra…", false, []⟩,
  ⟨"344", "Family P…", false, []⟩,
  ⟨"345", "Code of …", false, []⟩,
  ⟨"346", "Code of …", false, []⟩,
  ⟨"347", "Code of …", false, []⟩
]
private def catalogueNumbers : List String := ["296", "297", "298", "299", "30", "300", "301", "302", "303", "304", "307", "308", "309", "31", "311", "315", "316", "317", "319", "320", "321", "322", "323", "327", "328", "33", "331", "332", "334", "335", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
