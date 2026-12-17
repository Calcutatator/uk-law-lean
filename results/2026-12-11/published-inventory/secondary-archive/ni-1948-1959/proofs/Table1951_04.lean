import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"64", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"66", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"68", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Superann…", false, []⟩,
  ⟨"7", "Superann…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Agricult…", false, []⟩,
  ⟨"71", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Employme…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Parliame…", false, []⟩,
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
private def catalogueNumbers : List String := ["65", "66", "67", "69", "7", "70", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "93", "95", "96", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded] := by decide +kernel
