import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"325", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Road Tra…", false, ["Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"328", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"329", "Educatio…", true, ["- spent"]⟩,
  ⟨"33", "Bovine L…", true, ["- rev. 199…"]⟩,
  ⟨"330", "Housing …", false, []⟩,
  ⟨"331", "Housing …", false, []⟩,
  ⟨"332", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"333", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"334", "Social S…", false, []⟩,
  ⟨"335", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"337", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"338", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"339", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"34", "Companie…", false, []⟩,
  ⟨"340", "Enterpri…", false, []⟩,
  ⟨"341", "Local", true, []⟩,
  ⟨"342", "Fuel Con…", true, ["- spent"]⟩,
  ⟨"343", "Family L…", false, []⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Royal Ul…", false, []⟩,
  ⟨"346", "Ulster S…", false, []⟩,
  ⟨"347", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"348", "Commissi…", true, ["- rev. 198…"]⟩,
  ⟨"349", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"35", "Preventi…", false, ["Am. - 19…"]⟩,
  ⟨"350", "Petty Se…", false, []⟩,
  ⟨"351", "Social S…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 2 r…", "Regs. 3 …", "Reg. 15 …", "Regs. 16…", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Regs. 28…", "Schs. 1 …"]⟩,
  ⟨"352", "Agricult…", false, []⟩,
  ⟨"353", "Sheep He…", false, []⟩,
  ⟨"354", "Lands Tr…", false, []⟩,
  ⟨"355", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"356", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"357", "Public S…", false, []⟩,
  ⟨"358", "Diseases…", false, []⟩,
  ⟨"359", "Medicine…", false, ["Am. - 19…", "Art. 3 a…"]⟩,
  ⟨"36", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"360", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"362", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"363", "Business…", false, []⟩
]
private def catalogueNumbers : List String := ["325", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "342", "343", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362", "363"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
