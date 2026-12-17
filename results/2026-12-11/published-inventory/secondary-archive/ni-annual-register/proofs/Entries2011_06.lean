import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Poultry …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 11 …", "Reg. 12 …", "Sch. 1 a…"]⟩,
  ⟨"316", "One-Way …", false, []⟩,
  ⟨"317", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"318", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"319", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"32", "Tullyrai…", false, []⟩,
  ⟨"320", "Healthy …", false, []⟩,
  ⟨"321", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"322", "Parking …", false, ["Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Art. 11 …", "Art. 12 …", "Sch. 1 s…", "Sch. 2 s…", "Sch. 2 a…"]⟩,
  ⟨"323", "Civil Re…", false, []⟩,
  ⟨"324", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"325", "Eel Fish…", false, []⟩,
  ⟨"326", "Local Go…", false, ["Reg. 3 a…"]⟩,
  ⟨"327", "Health a…", false, []⟩,
  ⟨"328", "Motor Ve…", false, []⟩,
  ⟨"329", "Road Veh…", false, []⟩,
  ⟨"33", "Back Str…", false, []⟩,
  ⟨"330", "Price Ma…", false, []⟩,
  ⟨"331", "Weights …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 15 …", "Sch. 1 a…", "Sch. 5 a…", "Sch. 6 r…", "Sch. 7 a…"]⟩,
  ⟨"332", "Dogs (Am…", false, []⟩,
  ⟨"333", "Cycle Ro…", false, []⟩,
  ⟨"334", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"335", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"336", "Route F1…", false, []⟩,
  ⟨"337", "Orchard …", false, []⟩,
  ⟨"338", "Housing …", false, []⟩,
  ⟨"339", "Homeless…", false, []⟩,
  ⟨"34", "Candahar…", false, []⟩,
  ⟨"340", "Trunk Ro…", false, []⟩,
  ⟨"341", "Dogwood …", false, []⟩,
  ⟨"342", "Old Mill…", false, []⟩,
  ⟨"343", "Footpath…", false, []⟩,
  ⟨"344", "Hanover …", false, []⟩,
  ⟨"345", "Former R…", false, []⟩,
  ⟨"346", "Ballybla…", false, []⟩,
  ⟨"347", "Registra…", false, []⟩,
  ⟨"348", "Land Reg…", true, ["- rev. 201…"]⟩,
  ⟨"349", "Cattle I…", false, []⟩,
  ⟨"35", "Strangfo…", true, ["- rev. 201…"]⟩,
  ⟨"350", "Agency W…", false, ["Reg. mod…", "Reg. 6 a…", "Reg. 18 …", "Reg. 18A…", "Sch. 6 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

