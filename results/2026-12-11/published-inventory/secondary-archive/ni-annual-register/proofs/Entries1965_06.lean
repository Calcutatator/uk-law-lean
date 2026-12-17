import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "No Detai…", true, []⟩,
  ⟨"57", "Health A…", true, ["- spent"]⟩,
  ⟨"58", "Agricult…", false, ["Am.- 197…"]⟩,
  ⟨"59", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Northern…", true, ["- spent"]⟩,
  ⟨"60", "Increase…", false, []⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Housing …", true, ["- spent"]⟩,
  ⟨"64", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"66", "Royal Ul…", false, []⟩,
  ⟨"67", "Ulster S…", false, []⟩,
  ⟨"68", "Local", false, []⟩,
  ⟨"69", "Live Sto…", false, ["- rev. 196…"]⟩,
  ⟨"7", "Accredit…", false, ["- rev. wit…"]⟩,
  ⟨"70", "Cattle H…", false, ["- spent"]⟩,
  ⟨"71", "Local", false, []⟩,
  ⟨"72", "Clean Ai…", false, []⟩,
  ⟨"73", "Dark Smo…", false, []⟩,
  ⟨"74", "Dark Smo…", false, []⟩,
  ⟨"75", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "National…", true, ["- rev. 196…"]⟩,
  ⟨"79", "National…", true, ["- spent"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "National…", true, ["- rev. 197…"]⟩,
  ⟨"81", "County C…", true, ["- spent"]⟩,
  ⟨"82", "School P…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Local", true, []⟩,
  ⟨"84", "Postgrad…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Cattle (…", true, ["- spent in…"]⟩,
  ⟨"87", "Legal Ai…", false, []⟩,
  ⟨"88", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Baking W…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .italicWithoutClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "54" "55" = .lt := by decide +kernel

