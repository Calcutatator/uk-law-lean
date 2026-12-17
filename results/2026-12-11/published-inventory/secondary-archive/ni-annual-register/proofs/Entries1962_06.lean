import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"87", "Electora…", true, ["- spent"]⟩,
  ⟨"88", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"89", "Electora…", true, ["- spent"]⟩,
  ⟨"9", "Housing …", true, ["- spent"]⟩,
  ⟨"90", "Emulsifi…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Food Sta…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Milk (Em…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Wholesal…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Supreme …", true, ["- rev. 196…"]⟩,
  ⟨"96", "National…", true, ["- spent"]⟩,
  ⟨"97", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"98", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Dressmak…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "86" "87" = .lt := by decide +kernel

