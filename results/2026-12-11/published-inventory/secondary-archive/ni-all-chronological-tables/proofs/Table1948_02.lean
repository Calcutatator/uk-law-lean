import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"181", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"183", "Factorie…", false, []⟩,
  ⟨"184", "Educatio…", true, ["- spent"]⟩,
  ⟨"185", "National…", true, ["- rev. 196…"]⟩,
  ⟨"186", "Health S…", true, ["- rev. 194…"]⟩,
  ⟨"187", "Public H…", true, ["- spent"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Health S…", true, ["- spent"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "National…", true, ["- rev. 195…"]⟩,
  ⟨"193", "National…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Health S…", true, ["- spent"]⟩,
  ⟨"195", "Health S…", true, ["- spent"]⟩,
  ⟨"196", "National…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Health S…", true, ["- spent"]⟩,
  ⟨"198", "National…", true, ["- rev. 196…"]⟩,
  ⟨"199", "National…", true, ["- spent"]⟩,
  ⟨"2", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"20", "Dangerou…", true, ["- spent"]⟩,
  ⟨"200", "National…", true, ["- spent"]⟩,
  ⟨"201", "National…", true, ["- rev. 196…"]⟩,
  ⟨"202", "Belfast …", true, ["- spent"]⟩,
  ⟨"203", "National…", true, ["- spent"]⟩,
  ⟨"204", "National…", true, ["- rev. 196…"]⟩,
  ⟨"205", "National…", true, ["- spent"]⟩,
  ⟨"206", "National…", true, ["- spent"]⟩,
  ⟨"207", "National…", true, ["- spent"]⟩,
  ⟨"208", "National…", true, ["- rev. 197…"]⟩,
  ⟨"209", "National…", true, ["- rev. 194…"]⟩,
  ⟨"21", "Public H…", true, ["- spent"]⟩,
  ⟨"210", "National…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Local", true, []⟩,
  ⟨"212", "National…", true, ["- rev. 196…"]⟩,
  ⟨"213", "National…", true, ["- rev. 196…"]⟩,
  ⟨"214", "National…", true, ["- rev. 195…"]⟩,
  ⟨"215", "National…", true, ["- spent"]⟩,
  ⟨"216", "Civil En…", true, ["- rev. 194…"]⟩,
  ⟨"217", "National…", true, ["- rev. 196…"]⟩,
  ⟨"218", "National…", true, ["- expired"]⟩,
  ⟨"219", "National…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"220", "National…", true, ["- rev. 196…"]⟩,
  ⟨"221", "National…", false, ["Am.- 195…"]⟩,
  ⟨"222", "National…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Training…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["181", "182", "183", "184", "185", "186", "187", "19", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "202", "204", "205", "206", "207", "208", "209", "21", "210", "212", "213", "214", "216", "217", "218", "219", "22", "220", "221", "222", "223"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
