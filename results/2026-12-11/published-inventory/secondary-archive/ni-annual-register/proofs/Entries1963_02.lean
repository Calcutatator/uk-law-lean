import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"172", "Ice-Crea…", true, ["- rev. 196…"]⟩,
  ⟨"173", "Mental P…", true, ["- rev. 198…"]⟩,
  ⟨"174", "Ulster S…", false, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Diseases…", false, ["Saved - …", "Art. 4 e…", "Art. 6 e…"]⟩,
  ⟨"179", "Slaughte…", true, ["- spent"]⟩,
  ⟨"18", "Ionising…", false, []⟩,
  ⟨"180", "Lifting …", false, ["- rev. wit…"]⟩,
  ⟨"181", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Marketin…", true, ["- rev. 196…"]⟩,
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
  ⟨"207", "Brucello…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "171" "172" = .lt := by decide +kernel

