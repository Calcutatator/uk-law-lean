import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"288", "General …", false, ["Reg. 4 a…", "Reg. 4 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8A …"]⟩,
  ⟨"289", "Income S…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Child Su…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 9 a…"]⟩,
  ⟨"290", "Legal Ad…", false, []⟩,
  ⟨"291", "Fisherie…", false, ["Byelaw 2…", "Byelaw 7…", "Sch. 1 s…"]⟩,
  ⟨"292", "Bovine S…", false, ["- rev. wit…"]⟩,
  ⟨"293", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Communit…", false, []⟩,
  ⟨"295", "Genetica…", true, ["- rev. 201…"]⟩,
  ⟨"296", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"297", "Medicine…", false, []⟩,
  ⟨"298", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Road Tra…", false, []⟩,
  ⟨"3", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"30", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"300", "Medicine…", false, []⟩,
  ⟨"301", "Medicine…", false, []⟩,
  ⟨"302", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"304", "Medicine…", false, []⟩,
  ⟨"305", "Medicine…", false, []⟩,
  ⟨"306", "Medicine…", false, []⟩,
  ⟨"307", "Prescrip…", false, []⟩,
  ⟨"308", "Social S…", false, []⟩,
  ⟨"309", "General …", false, []⟩,
  ⟨"31", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"311", "Communit…", false, []⟩,
  ⟨"312", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"313", "Northern…", false, ["Regs. am…", "Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 s…", "Reg. 10 …", "Reg. 47 …"]⟩,
  ⟨"314", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"315", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"316", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"317", "Life Sen…", false, ["- rev. wit…"]⟩,
  ⟨"318", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Part-tim…", false, []⟩,
  ⟨"32", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Bus Lane…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …"]⟩,
  ⟨"321", "Bus Lane…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …"]⟩,
  ⟨"322", "Adoption…", false, []⟩,
  ⟨"323", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Health a…", false, []⟩,
  ⟨"325", "Control …", false, []⟩,
  ⟨"326", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"327", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"328", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"329", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Loading …", false, []⟩,
  ⟨"330", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"331", "Beet See…", true, ["- rev. 200…"]⟩,
  ⟨"332", "Rural De…", false, []⟩,
  ⟨"333", "Trunk Ro…", false, []⟩,
  ⟨"334", "Trunk Ro…", false, []⟩,
  ⟨"335", "Trunk Ro…", false, []⟩,
  ⟨"336", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"337", "Life Sen…", false, []⟩,
  ⟨"338", "Street W…", false, []⟩,
  ⟨"339", "General …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "298", "299", "3", "302", "303", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32", "322", "324", "327", "328", "329", "330", "331", "332", "336", "337", "338", "339"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
