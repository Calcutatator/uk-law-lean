import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"303", "Local Go…", false, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Housing …", false, []⟩,
  ⟨"306", "Housing …", false, []⟩,
  ⟨"307", "National…", true, ["- spent"]⟩,
  ⟨"308", "National…", true, ["- rev. 197…"]⟩,
  ⟨"309", "Local Go…", false, []⟩,
  ⟨"31", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Fire Ser…", false, []⟩,
  ⟨"311", "Enterpri…", false, []⟩,
  ⟨"312", "No Detai…", true, []⟩,
  ⟨"313", "Local Go…", false, ["Am. - 19…", "Art. 5 r…"]⟩,
  ⟨"314", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"315", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Police C…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 5 …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Regs. 12…"]⟩,
  ⟨"317", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"318", "Increase…", false, []⟩,
  ⟨"319", "National…", true, ["- spent"]⟩,
  ⟨"32", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"320", "National…", true, ["- rev. 197…"]⟩,
  ⟨"321", "National…", true, ["- spent"]⟩,
  ⟨"322", "National…", true, ["- rev. 197…"]⟩,
  ⟨"323", "Health a…", false, []⟩,
  ⟨"324", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Historic…", false, []⟩,
  ⟨"326", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"327", "Housing …", false, []⟩,
  ⟨"328", "Housing …", false, []⟩,
  ⟨"329", "Housing …", false, []⟩,
  ⟨"33", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"330", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"331", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"332", "Health a…", false, []⟩,
  ⟨"333", "Local", true, []⟩,
  ⟨"334", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"335", "Local Go…", false, []⟩,
  ⟨"336", "Vehicles…", false, []⟩,
  ⟨"337", "Vehicles…", false, []⟩,
  ⟨"338", "Driving …", false, []⟩,
  ⟨"339", "Driving …", false, ["Contd. i…"]⟩,
  ⟨"34", "Northern…", false, []⟩,
  ⟨"340", "Local Go…", false, []⟩
]
private def catalogueNumbers : List String := ["303", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "332", "334", "335", "336", "337", "338", "339", "34", "340"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
