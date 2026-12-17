import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Housing …", false, []⟩,
  ⟨"186", "Importat…", false, []⟩,
  ⟨"187", "Solid Pa…", true, ["- rev. 197…"]⟩,
  ⟨"188", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Game Pre…", true, ["- expired"]⟩,
  ⟨"190", "National…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"193", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Superann…", false, []⟩,
  ⟨"195", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"197", "Friendly…", false, []⟩,
  ⟨"198", "Aid to I…", false, ["- rev. wit…"]⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Noxious …", false, []⟩,
  ⟨"20", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Medicine…", false, []⟩,
  ⟨"201", "Medicine…", false, []⟩,
  ⟨"202", "Medicine…", false, []⟩,
  ⟨"203", "\"Pelican…", false, []⟩,
  ⟨"204", "Industri…", false, []⟩,
  ⟨"205", "Miscella…", false, ["Am.- 198…"]⟩,
  ⟨"206", "Coroners…", false, ["Am.- 197…"]⟩,
  ⟨"207", "Local", true, []⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Local", true, []⟩,
  ⟨"21", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"210", "Hat, Cap…", false, []⟩,
  ⟨"211", "Sugar, C…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Sugar, C…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Industri…", false, []⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Local", true, []⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Industri…", false, []⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Resettle…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "Members'…", false, []⟩,
  ⟨"227", "Licensin…", false, []⟩,
  ⟨"228", "Poisons …", true, ["- spent"]⟩,
  ⟨"229", "Poisons …", true, ["- rev. 197…"]⟩,
  ⟨"23", "Child-Mi…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"231", "Police A…", false, []⟩,
  ⟨"232", "Police A…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["185", "186", "187", "188", "190", "191", "192", "193", "194", "195", "196", "197", "198", "2", "20", "203", "204", "205", "206", "21", "210", "211", "212", "213", "214", "218", "219", "220", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
