import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"70", "No Detai…", true, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "No Detai…", true, []⟩,
  ⟨"73", "No Detai…", true, []⟩,
  ⟨"74", "No Detai…", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"78", "No Detai…", true, []⟩,
  ⟨"79", "No Detai…", true, []⟩,
  ⟨"8", "Sale of …", true, ["- spent"]⟩,
  ⟨"80", "No Detai…", true, []⟩,
  ⟨"81", "No Detai…", true, []⟩,
  ⟨"82", "Constabu…", false, ["Am. - 19…"]⟩,
  ⟨"83", "Marketin…", true, ["- spent"]⟩,
  ⟨"84", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"85", "Unlawful…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Intoxica…", true, ["- expired"]⟩,
  ⟨"89", "Unemploy…", true, ["- expired"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "National…", true, ["- rev. 193…"]⟩,
  ⟨"91", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"92", "Poor Law…", true, ["- spent"]⟩,
  ⟨"93", "Public H…", true, ["- spent"]⟩,
  ⟨"94", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"95", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Treasury…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .expired, .expired, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "7" "70" = .lt := by decide +kernel

