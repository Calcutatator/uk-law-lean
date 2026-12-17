import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"83", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Marketin…", true, ["- spent"]⟩,
  ⟨"85", "National…", true, ["- rev. 196…"]⟩,
  ⟨"86", "National…", false, ["Am. - 19…"]⟩,
  ⟨"87", "Accredit…", true, ["- supersed…"]⟩,
  ⟨"88", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Transpor…", true, ["- spent"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"92", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"93", "Royal Ul…", false, []⟩,
  ⟨"94", "Ulster S…", false, []⟩,
  ⟨"95", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Northern…", true, ["- spent"]⟩,
  ⟨"97", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"98", "Arsenic …", true, ["- rev. 201…"]⟩,
  ⟨"99", "Colourin…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "82" "83" = .lt := by decide +kernel

