import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"184", "Stock Tr…", false, []⟩,
  ⟨"185", "Housing …", true, ["- spent"]⟩,
  ⟨"186", "Housing …", true, ["- spent"]⟩,
  ⟨"187", "Local Go…", false, []⟩,
  ⟨"188", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"189", "Agricult…", false, ["Am.- 197…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"191", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"192", "Stock Tr…", true, ["- rev. 196…"]⟩,
  ⟨"193", "Ulster M…", false, ["Am. - 19…"]⟩,
  ⟨"194", "Finance …", false, []⟩,
  ⟨"195", "Local", true, []⟩,
  ⟨"196", "Collecti…", false, []⟩,
  ⟨"197", "Poisons …", true, ["- spent"]⟩,
  ⟨"198", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"199", "Coroners…", false, ["Am.- 196…", "Rule 9 s…", "Rule 19 …", "Rule 38 …", "Sch. 3 r…"]⟩,
  ⟨"2", "Marketin…", true, ["- spent"]⟩,
  ⟨"20", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"200", "Local Ed…", false, []⟩,
  ⟨"201", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"202", "National…", true, ["- rev. 196…"]⟩,
  ⟨"203", "National…", true, ["- rev. 196…"]⟩,
  ⟨"204", "Local Go…", false, []⟩,
  ⟨"205", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"206", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"207", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Further …", true, ["- rev. 197…"]⟩,
  ⟨"211", "Companie…", false, []⟩,
  ⟨"212", "County a…", true, ["- spent"]⟩,
  ⟨"213", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Northern…", true, ["- expired"]⟩,
  ⟨"215", "Slaughte…", false, []⟩,
  ⟨"216", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"217", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"218", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"219", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "4.5% Uls…", false, ["- rev. wit…"]⟩,
  ⟨"221", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"222", "Radioact…", false, ["- rev. 201…", "Art. 3 a…"]⟩,
  ⟨"223", "Local", true, []⟩,
  ⟨"224", "Wild Bir…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "209", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "224"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
