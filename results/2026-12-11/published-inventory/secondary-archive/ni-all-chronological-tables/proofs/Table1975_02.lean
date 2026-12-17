import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"182", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"183", "Secondar…", false, []⟩,
  ⟨"184", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"185", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"186", "Social S…", false, []⟩,
  ⟨"187", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Planning…", false, []⟩,
  ⟨"189", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"19", "Social S…", false, ["Am.- 197…", "Mod. - S…", "Appl. wi…", "Reg. 1 a…", "Regs. 2,…", "Reg. 3 a…", "Reg. 3A …", "Reg. 3B …", "Regs. 5,…"]⟩,
  ⟨"190", "Shipbuil…", false, ["- rev. wit…"]⟩,
  ⟨"191", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Northern…", false, []⟩,
  ⟨"196", "Game Pre…", true, ["- expired"]⟩,
  ⟨"197", "Medicine…", false, []⟩,
  ⟨"198", "Industri…", false, []⟩,
  ⟨"199", "Industri…", false, []⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Juries (…", false, []⟩,
  ⟨"201", "Juries (…", false, []⟩,
  ⟨"202", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"203", "Chromium…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Exportat…", false, ["Art. 3 r…"]⟩,
  ⟨"206", "County C…", false, []⟩,
  ⟨"207", "Jurors (…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Legal Ad…", false, []⟩,
  ⟨"209", "Legal Ad…", false, []⟩,
  ⟨"21", "Housing …", false, ["Am. - 19…"]⟩,
  ⟨"210", "Legal Ai…", false, []⟩,
  ⟨"211", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Coroners…", false, []⟩,
  ⟨"215", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"216", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"217", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"218", "Family A…", false, []⟩,
  ⟨"219", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Juries (…", true, ["- rev. 197…"]⟩,
  ⟨"220", "Pigs (Fe…", false, []⟩
]
private def catalogueNumbers : List String := ["182", "183", "184", "185", "186", "187", "188", "19", "190", "191", "192", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "217", "218", "219", "22", "220"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
