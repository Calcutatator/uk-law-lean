import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"188", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Further …", true, ["- rev. 197…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"191", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"193", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"194", "Gassing …", true, ["- rev. 198…"]⟩,
  ⟨"195", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"197", "National…", true, ["- rev. 197…"]⟩,
  ⟨"198", "Governme…", true, ["- rev. 197…"]⟩,
  ⟨"199", "Horned C…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"201", "Game Pre…", true, ["- expired"]⟩,
  ⟨"202", "Game Pre…", true, ["- expired"]⟩,
  ⟨"203", "National…", true, ["- rev. 197…"]⟩,
  ⟨"204", "National…", true, ["- spent"]⟩,
  ⟨"205", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"206", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"207", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Cattle (…", true, ["- rev. 196…"]⟩,
  ⟨"209", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"211", "Herbage …", true, ["- spent"]⟩,
  ⟨"212", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"215", "Breathin…", true, ["- rev. 199…"]⟩,
  ⟨"216", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"217", "Weights …", false, []⟩,
  ⟨"218", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"219", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"221", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"222", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"223", "National…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Family A…", true, ["- spent"]⟩,
  ⟨"227", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"228", "Health S…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "200", "203", "204", "205", "206", "207", "208", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226", "227", "228"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
