import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"79", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"8", "Fertilis…", true, ["- spent"]⟩,
  ⟨"80", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Hire-Pur…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Fees to …", true, ["- rev. 196…"]⟩,
  ⟨"83", "Control …", true, ["- spent"]⟩,
  ⟨"84", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"85", "Unemploy…", true, ["- spent"]⟩,
  ⟨"86", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"87", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Conserva…", true, ["- expired"]⟩,
  ⟨"9", "Warble F…", true, ["- rev.1947…"]⟩,
  ⟨"90", "Poisons …", true, ["- spent"]⟩,
  ⟨"91", "Oats (Co…", true, ["- spent"]⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Public S…", true, ["- spent"]⟩,
  ⟨"94", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Workmen'…", true, ["- spent"]⟩,
  ⟨"96", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"97", "National…", true, ["- spent"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .italicWithoutClassifiedEnding, .spent, .spent, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local] := by decide +kernel

example : compare "78" "79" = .lt := by decide +kernel

