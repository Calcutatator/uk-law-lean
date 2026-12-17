import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"74", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"75", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"77", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Belfast …", true, ["- rev. 195…"]⟩,
  ⟨"79", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Advertis…", true, ["- rev. 195…"]⟩,
  ⟨"80", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Nursery …", true, ["- rev. 196…"]⟩,
  ⟨"84", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Scutch M…", true, ["- spent"]⟩,
  ⟨"87", "Stormont…", false, ["Am.- 195…"]⟩,
  ⟨"88", "Boards o…", true, ["- spent"]⟩,
  ⟨"89", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"9", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"91", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Audit: E…", false, []⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Intoxica…", true, ["- expired"]⟩,
  ⟨"96", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"97", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"98", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"99", "Seeds (A…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "73" "74" = .lt := by decide +kernel

