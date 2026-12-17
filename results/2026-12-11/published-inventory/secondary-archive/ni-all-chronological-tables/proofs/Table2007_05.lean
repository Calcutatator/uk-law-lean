import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"315", "Newton H…", false, []⟩,
  ⟨"316", "Elgin St…", false, []⟩,
  ⟨"317", "Motor Ve…", false, []⟩,
  ⟨"318", "Road Tra…", false, []⟩,
  ⟨"319", "Road Tra…", false, ["Art. 1A …", "Art. 2 a…", "Art. 2A …", "Sch. 1 a…", "Sch. sub…", "Sch. 1 s…", "Sch. 2 a…"]⟩,
  ⟨"32", "Welfare …", false, []⟩,
  ⟨"320", "Energy (…", false, []⟩,
  ⟨"321", "Electric…", false, ["Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"322", "Electric…", false, []⟩,
  ⟨"323", "Road Tra…", false, []⟩,
  ⟨"324", "Family P…", false, []⟩,
  ⟨"325", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"326", "Student …", false, []⟩,
  ⟨"327", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"328", "Student …", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Sch. am.…"]⟩,
  ⟨"329", "Educatio…", false, ["Reg. 7 r…"]⟩,
  ⟨"33", "Dairy Pr…", false, ["Reg. 3 r…"]⟩,
  ⟨"330", "Social S…", false, []⟩,
  ⟨"331", "Health P…", false, []⟩,
  ⟨"332", "Social S…", false, []⟩,
  ⟨"333", "Plant He…", false, []⟩,
  ⟨"334", "Protecti…", false, []⟩,
  ⟨"335", "Welfare …", false, []⟩,
  ⟨"336", "Students…", false, ["Reg. 5 a…", "Reg. 13 …", "Sch. rev…"]⟩,
  ⟨"337", "Pneumoco…", false, []⟩,
  ⟨"338", "Occupati…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"339", "Transmis…", false, []⟩,
  ⟨"34", "Allocati…", false, []⟩,
  ⟨"340", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"341", "Social S…", false, []⟩,
  ⟨"342", "Further …", true, ["- rev 2008…"]⟩,
  ⟨"343", "Industri…", false, []⟩,
  ⟨"344", "Company …", false, []⟩,
  ⟨"345", "Conserva…", false, []⟩,
  ⟨"346", "Roads (E…", false, []⟩,
  ⟨"347", "Child Su…", false, ["Regs. 3,…"]⟩,
  ⟨"348", "Misuse o…", false, []⟩,
  ⟨"349", "Nutritio…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 8 r…"]⟩,
  ⟨"35", "Prohibit…", false, ["Sch. am.…"]⟩,
  ⟨"350", "Route U1…", false, []⟩,
  ⟨"351", "Queens R…", false, []⟩,
  ⟨"352", "Food (Su…", true, ["- rev. 201…"]⟩,
  ⟨"353", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"354", "Pig Prod…", false, []⟩,
  ⟨"355", "Environm…", false, []⟩,
  ⟨"356", "Thornhil…", false, []⟩,
  ⟨"357", "Export R…", false, ["Reg. 2 a…", "Regs. 4 …", "Regs. 5,…", "Regs. 8,…"]⟩
]
private def catalogueNumbers : List String := ["317", "318", "319", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "352", "354", "355", "357"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
