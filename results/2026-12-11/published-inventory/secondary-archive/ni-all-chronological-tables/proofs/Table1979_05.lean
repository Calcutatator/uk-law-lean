import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"322", "Road Tra…", false, []⟩,
  ⟨"323", "Unsolici…", false, []⟩,
  ⟨"324", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Companie…", true, ["- spent"]⟩,
  ⟨"326", "Transpla…", true, ["- rev. 198…"]⟩,
  ⟨"327", "Building…", true, ["- spent"]⟩,
  ⟨"328", "Local", true, []⟩,
  ⟨"329", "Local", true, []⟩,
  ⟨"33", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"330", "Weight R…", true, ["- rev. 198…"]⟩,
  ⟨"331", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"332", "Lough Er…", false, []⟩,
  ⟨"333", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"334", "Gas Cyli…", true, ["- rev. 199…"]⟩,
  ⟨"335", "Register…", false, []⟩,
  ⟨"336", "Local", true, []⟩,
  ⟨"337", "Local", true, []⟩,
  ⟨"338", "Pensions…", false, []⟩,
  ⟨"339", "Pensions…", false, []⟩,
  ⟨"34", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Local", true, []⟩,
  ⟨"341", "Prohibit…", false, []⟩,
  ⟨"342", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"343", "Prohibit…", false, []⟩,
  ⟨"344", "Prohibit…", false, []⟩,
  ⟨"345", "Prohibit…", false, []⟩,
  ⟨"346", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"347", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Prohibit…", false, []⟩,
  ⟨"349", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"35", "Ready-ma…", true, ["- rev. 198…"]⟩,
  ⟨"350", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"351", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"352", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"353", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"354", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"355", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"356", "Prohibit…", false, []⟩,
  ⟨"357", "Agricult…", false, []⟩,
  ⟨"358", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"359", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"360", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Child Be…", false, []⟩,
  ⟨"362", "‘Pelican…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["322", "323", "324", "325", "326", "327", "33", "330", "331", "332", "333", "334", "335", "338", "339", "34", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356", "357", "358", "359", "36", "360", "361", "362"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
