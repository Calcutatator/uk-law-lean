import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"84", "Probate:…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Educatio…", true, ["- spent"]⟩,
  ⟨"86", "Agricult…", false, []⟩,
  ⟨"87", "National…", true, ["- rev. 193…"]⟩,
  ⟨"88", "Civil Au…", true, ["- spent"]⟩,
  ⟨"89", "Intoxica…", true, ["- expired"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Petty Se…", false, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"96", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Bacon Ma…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .local, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .expired, .revocationRecorded, .local, .revocationRecorded, .spent] := by decide +kernel

example : compare "83" "84" = .lt := by decide +kernel

