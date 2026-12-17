import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"69", "Parrots …", true, ["- spent"]⟩,
  ⟨"7", "Dogs (Li…", true, ["- spent"]⟩,
  ⟨"70", "Local Go…", false, []⟩,
  ⟨"71", "Housing …", true, ["- expired"]⟩,
  ⟨"72", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Foot-and…", true, ["- spent"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Employme…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Rent Res…", false, ["Am.- 195…"]⟩,
  ⟨"81", "Foot-and…", true, ["- rev. 197…"]⟩,
  ⟨"82", "National…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"84", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"86", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"87", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Royal Ul…", false, []⟩,
  ⟨"9", "O. in Co…", true, ["- spent"]⟩,
  ⟨"90", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Foot-and…", true, ["- spent"]⟩,
  ⟨"93", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"94", "Intoxica…", true, ["- expired"]⟩,
  ⟨"95", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"97", "Housing …", true, ["- spent"]⟩,
  ⟨"98", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"99", "Foyle Ar…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "68" "69" = .lt := by decide +kernel

