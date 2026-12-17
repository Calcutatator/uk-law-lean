import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"302", "Rate Reb…", true, ["- rev. 197…"]⟩,
  ⟨"303", "Local", true, []⟩,
  ⟨"304", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"305", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"306", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"307", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"308", "Compensa…", false, []⟩,
  ⟨"309", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"31", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"310", "Local", true, []⟩,
  ⟨"311", "Local", true, []⟩,
  ⟨"312", "Local", true, []⟩,
  ⟨"313", "Medicine…", false, []⟩,
  ⟨"314", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"315", "Insuranc…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Pigs (Fe…", false, []⟩,
  ⟨"317", "Patients…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Motor Ca…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Local", true, []⟩,
  ⟨"32", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"320", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"322", "Sex Disc…", false, ["Reg. 4 a…"]⟩,
  ⟨"323", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"324", "Landing …", true, ["- rev. 198…"]⟩,
  ⟨"325", "Livestoc…", true, ["- rev. 198…"]⟩,
  ⟨"326", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"327", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"328", "Vitreous…", true, ["- rev. SI …"]⟩,
  ⟨"329", "Child Be…", false, ["Am. - 19…", "Reg. 2 r…"]⟩,
  ⟨"33", "Warble F…", false, ["Art. 5 r…"]⟩,
  ⟨"330", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"331", "Roads (T…", true, ["- expired"]⟩,
  ⟨"332", "Local", true, []⟩,
  ⟨"333", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"335", "Selectiv…", false, []⟩,
  ⟨"336", "Charges …", true, ["- rev. 198…"]⟩,
  ⟨"337", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"338", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"339", "Medicine…", false, []⟩,
  ⟨"34", "Housing …", false, ["Subst. -…"]⟩,
  ⟨"340", "Coroners…", false, []⟩,
  ⟨"341", "Poisons …", true, ["- spent"]⟩,
  ⟨"342", "Poisons …", true, ["- rev. 198…"]⟩,
  ⟨"343", "Legal Ad…", false, []⟩,
  ⟨"344", "Legal Ad…", false, []⟩,
  ⟨"345", "Legal Ai…", false, []⟩
]
private def catalogueNumbers : List String := ["302", "304", "305", "306", "307", "308", "309", "31", "314", "315", "316", "317", "318", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "333", "334", "335", "336", "337", "338", "34", "340", "341", "342", "343", "344", "345"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
