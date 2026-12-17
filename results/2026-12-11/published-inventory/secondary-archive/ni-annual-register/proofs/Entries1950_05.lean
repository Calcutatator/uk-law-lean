import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Superann…", false, []⟩,
  ⟨"71", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"73", "Public H…", true, ["- spent"]⟩,
  ⟨"74", "Scientif…", true, ["- rev. 195…"]⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Mechanic…", true, ["- spent"]⟩,
  ⟨"79", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"8", "Gas - Ra…", true, ["- expired"]⟩,
  ⟨"80", "Housing …", true, ["- expired"]⟩,
  ⟨"81", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"82", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"83", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"84", "National…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"86", "Adoption…", true, ["- rev. 196…"]⟩,
  ⟨"87", "Factorie…", false, ["Am.- 195…"]⟩,
  ⟨"88", "Intoxica…", true, ["- expired"]⟩,
  ⟨"89", "Intercha…", true, ["- rev. 195…"]⟩,
  ⟨"9", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"90", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"91", "Marketin…", true, ["- spent"]⟩,
  ⟨"92", "Dangerou…", true, ["- spent"]⟩,
  ⟨"93", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"94", "Employme…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"96", "Parliame…", true, ["supersed…"]⟩,
  ⟨"97", "Ulster S…", false, ["Am.- 195…", "Sch. 6 a…"]⟩,
  ⟨"98", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"99", "Royal Ul…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .noClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "68" "69" = .lt := by decide +kernel

