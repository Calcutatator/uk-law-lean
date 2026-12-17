import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"321", "Artifici…", false, []⟩,
  ⟨"322", "Babies' …", true, ["- rev. SI …"]⟩,
  ⟨"323", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"324", "Health S…", false, ["Am. - 19…"]⟩,
  ⟨"325", "Coroners…", false, []⟩,
  ⟨"326", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"327", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"328", "Local", true, []⟩,
  ⟨"329", "Perambul…", false, ["rev. in …"]⟩,
  ⟨"33", "Agricult…", false, []⟩,
  ⟨"330", "Local", true, []⟩,
  ⟨"331", "Companie…", true, ["- spent"]⟩,
  ⟨"332", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"333", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Educatio…", true, ["- rev. 198…"]⟩,
  ⟨"335", "Homes In…", true, ["- rev. 197…"]⟩,
  ⟨"336", "Prison R…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Legal Ad…", false, []⟩,
  ⟨"338", "Legal Ad…", false, []⟩,
  ⟨"339", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"340", "Remand (…", false, []⟩,
  ⟨"341", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"342", "Cosmetic…", true, ["- rev. SI …"]⟩,
  ⟨"343", "Local", true, []⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Royal Ul…", false, ["Pt. 3 re…"]⟩,
  ⟨"347", "Ulster S…", false, []⟩,
  ⟨"348", "Pollutio…", false, []⟩,
  ⟨"349", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"35", "State Sc…", true, ["- rev. 198…"]⟩,
  ⟨"350", "Control …", false, []⟩,
  ⟨"351", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"352", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"353", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"354", "Option M…", true, ["- rev. 197…"]⟩,
  ⟨"355", "Prohibit…", true, ["- spent"]⟩,
  ⟨"356", "Northern…", true, ["- Expired"]⟩,
  ⟨"357", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"358", "Royal Ul…", false, []⟩,
  ⟨"359", "Ulster S…", false, []⟩,
  ⟨"36", "Medicine…", false, []⟩,
  ⟨"360", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"361", "Code of …", false, ["- rev with…"]⟩,
  ⟨"362", "Industri…", false, []⟩,
  ⟨"363", "Legal Ai…", false, []⟩
]
private def catalogueNumbers : List String := ["321", "322", "323", "324", "325", "326", "327", "329", "33", "331", "332", "333", "334", "335", "336", "337", "338", "339", "340", "341", "342", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "360", "361", "362", "363"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
