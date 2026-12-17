import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"7", "Prison R…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"73", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Northern…", true, ["- spent"]⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Boundary…", false, []⟩,
  ⟨"78", "Local Go…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Housing …", true, ["- spent"]⟩,
  ⟨"8", "National…", true, ["- rev. 195…"]⟩,
  ⟨"80", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Housing …", true, ["- spent"]⟩,
  ⟨"82", "Intoxica…", true, ["- expired"]⟩,
  ⟨"83", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"84", "Atrophic…", true, ["- rev. 196…"]⟩,
  ⟨"85", "National…", true, ["- rev. 196…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Harbour …", true, ["- spent"]⟩,
  ⟨"88", "Sheep Sc…", true, ["- rev. 197…"]⟩,
  ⟨"89", "Sheep Di…", true, ["- rev. 195…"]⟩,
  ⟨"9", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Civil Au…", true, ["- spent"]⟩,
  ⟨"91", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"93", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Marketin…", true, ["- spent"]⟩,
  ⟨"95", "Rate of …", true, ["- spent"]⟩,
  ⟨"96", "National…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Slaughte…", true, ["- spent"]⟩,
  ⟨"98", "Royal Ul…", false, []⟩,
  ⟨"99", "Pigs Mar…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "69" "7" = .lt := by decide +kernel

