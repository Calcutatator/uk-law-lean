import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"293", "Vehicles…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"295", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Dogs (Bl…", false, []⟩,
  ⟨"297", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Road Hum…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Social S…", false, []⟩,
  ⟨"301", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"305", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"306", "Divis Co…", false, []⟩,
  ⟨"307", "Back Str…", false, []⟩,
  ⟨"308", "Lonsdale…", false, []⟩,
  ⟨"309", "Coates R…", false, []⟩,
  ⟨"31", "County C…", false, []⟩,
  ⟨"310", "Jaffa St…", false, []⟩,
  ⟨"311", "Back Str…", false, []⟩,
  ⟨"312", "Back Str…", false, []⟩,
  ⟨"313", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"315", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Level Cr…", true, ["- rev. 202…"]⟩,
  ⟨"318", "General …", true, ["- rev. 199…"]⟩,
  ⟨"319", "Weighing…", false, ["- rev. wit…"]⟩,
  ⟨"32", "Misuse o…", false, []⟩,
  ⟨"320", "Weights …", false, []⟩,
  ⟨"321", "Statutor…", false, ["Reg. 1 r…", "Reg. 1 a…", "Reg. 2 a…", "Sch. am.…", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 r…"]⟩,
  ⟨"322", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"323", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"325", "Old Rout…", false, []⟩,
  ⟨"326", "Route DR…", false, []⟩,
  ⟨"327", "Tavanagh…", false, []⟩,
  ⟨"328", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"329", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"33", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"330", "Magnolia…", false, []⟩,
  ⟨"331", "Grampian…", false, []⟩,
  ⟨"332", "Route C6…", false, []⟩,
  ⟨"333", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"335", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"336", "Suppleme…", false, []⟩,
  ⟨"337", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"339", "Level Cr…", true, ["- rev. 202…"]⟩,
  ⟨"34", "Redundan…", false, []⟩
]
private def catalogueNumbers : List String := ["293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "31", "313", "314", "315", "316", "317", "318", "319", "32", "320", "321", "322", "323", "324", "328", "329", "33", "333", "334", "335", "336", "337", "338", "339", "34"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
