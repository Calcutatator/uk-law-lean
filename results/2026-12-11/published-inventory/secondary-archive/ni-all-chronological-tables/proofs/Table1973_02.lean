import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"181", "Carnloug…", false, []⟩,
  ⟨"182", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"184", "General …", false, []⟩,
  ⟨"185", "Criminal…", false, []⟩,
  ⟨"186", "Butter S…", false, []⟩,
  ⟨"187", "County C…", false, []⟩,
  ⟨"188", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Industri…", false, []⟩,
  ⟨"19", "Grading …", false, []⟩,
  ⟨"190", "Industri…", false, []⟩,
  ⟨"191", "Firearm …", true, ["- rev. 197…"]⟩,
  ⟨"192", "Firearm …", true, ["- rev. 198…"]⟩,
  ⟨"193", "Housing …", false, []⟩,
  ⟨"194", "Housing …", false, []⟩,
  ⟨"195", "Housing …", false, []⟩,
  ⟨"196", "Lead in …", true, ["- rev. 197…"]⟩,
  ⟨"197", "Arsenic …", true, ["- rev. 201…"]⟩,
  ⟨"198", "Registra…", true, ["- spent"]⟩,
  ⟨"199", "Administ…", false, []⟩,
  ⟨"2", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"20", "Game Pre…", true, ["- expired"]⟩,
  ⟨"200", "European…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Health S…", false, ["Reg. 10 …"]⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"204", "Power Pr…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Blackfac…", false, []⟩,
  ⟨"206", "Schedule…", true, ["- rev. 198…"]⟩,
  ⟨"207", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"208", "Forest R…", true, ["- rev. 197…"]⟩,
  ⟨"209", "Seeds (A…", false, []⟩,
  ⟨"21", "Marketin…", false, ["Art. 3 a…", "Art. 5 s…", "Sch. add…"]⟩,
  ⟨"210", "Health a…", false, []⟩,
  ⟨"211", "Local Go…", false, ["Sch. am.…"]⟩,
  ⟨"212", "European…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Housing …", false, []⟩,
  ⟨"214", "Housing …", false, []⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Local", true, []⟩,
  ⟨"219", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Eggs (Fe…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "216", "219", "22"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
