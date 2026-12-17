import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"323", "Companie…", true, ["- spent."]⟩,
  ⟨"324", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"325", "Local", true, []⟩,
  ⟨"326", "African …", true, ["- rev. 200…"]⟩,
  ⟨"327", "Rate Reb…", false, ["Am.- 198…"]⟩,
  ⟨"328", "Local", true, []⟩,
  ⟨"329", "Traffic …", true, ["- spent"]⟩,
  ⟨"33", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"330", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"331", "Local", true, []⟩,
  ⟨"332", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"333", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"335", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Social S…", false, []⟩,
  ⟨"337", "One - Wa…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Local Go…", false, []⟩,
  ⟨"339", "Notifica…", false, ["- rev. wit…"]⟩,
  ⟨"34", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"340", "Clean Ai…", false, ["Sch. 1 p…", "Sch. 1 r…"]⟩,
  ⟨"341", "Companie…", true, ["- spent"]⟩,
  ⟨"342", "Local", true, []⟩,
  ⟨"343", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"344", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"345", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"346", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"347", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Local", true, []⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Local", true, []⟩,
  ⟨"351", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"352", "Safety S…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"356", "Local", true, []⟩,
  ⟨"357", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"359", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"36", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"360", "Companie…", false, []⟩,
  ⟨"361", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Stock Ex…", false, []⟩,
  ⟨"363", "Social S…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"364", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"365", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"366", "Legal Ad…", false, ["Am.- 198…", "Regs. 1,…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 5,…", "Reg. 7 a…", "Reg. 7 r…", "Reg 7A i…", "Reg. 7A …", "Reg 7B i…", "Reg. 7B …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 8A …", "Regs. 9-…", "Reg. 10 …", "Reg. 11 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg 19A …", "Reg. 19A…", "Regs. 19…", "Regs. 20…", "Reg. 22 …", "Reg. 22A…", "Reg. 23 …", "Regs. 24…", "Reg. 27 …", "Reg. 28 …", "Sch. 1 a…", "Sch. 2 a…", "Schs, 1,…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 r…"]⟩
]
private def catalogueNumbers : List String := ["323", "324", "326", "327", "329", "33", "330", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "343", "344", "345", "346", "347", "348", "351", "352", "353", "354", "355", "357", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
