import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "Jurors (…", true, ["- rev. 198…"]⟩,
  ⟨"193", "Magistra…", false, []⟩,
  ⟨"194", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"195", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"196", "County C…", false, []⟩,
  ⟨"197", "Local", true, []⟩,
  ⟨"198", "Local", true, []⟩,
  ⟨"199", "Game Pre…", true, ["- expired"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Weights …", true, ["- spent"]⟩,
  ⟨"200", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"202", "Social S…", false, []⟩,
  ⟨"203", "Child Be…", false, []⟩,
  ⟨"204", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"205", "Johne's …", true, ["- rev. SI …"]⟩,
  ⟨"206", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"207", "Solid Pa…", false, []⟩,
  ⟨"208", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"209", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Health a…", false, ["Reg. 2 r…", "Reg. 2 a…"]⟩,
  ⟨"210", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"211", "Sheep Im…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Blackfac…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Electora…", false, []⟩,
  ⟨"214", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"216", "College …", true, ["- rev. 197…"]⟩,
  ⟨"217", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"218", "Escallop…", true, ["- spent"]⟩,
  ⟨"219", "Pharmace…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Housing …", false, []⟩,
  ⟨"220", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"225", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"226", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Warble F…", false, []⟩,
  ⟨"229", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Rates (R…", true, ["- expired"]⟩,
  ⟨"230", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"232", "Industri…", false, []⟩,
  ⟨"233", "Code of …", true, ["- rev. 200…"]⟩,
  ⟨"234", "Prohibit…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["192", "193", "194", "195", "196", "199", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "222", "226", "227", "228", "23", "230", "231", "232", "233", "234"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
