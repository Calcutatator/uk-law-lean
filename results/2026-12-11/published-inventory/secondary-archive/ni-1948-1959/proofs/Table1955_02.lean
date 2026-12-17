import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"186", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"187", "Public H…", true, ["- spent"]⟩,
  ⟨"188", "Census o…", true, ["- expired"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "National…", true, ["- rev. 196…"]⟩,
  ⟨"190", "Housing …", true, ["- spent"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Iron and…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"195", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"196", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"197", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"198", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"199", "Gassing …", true, ["- rev. 196…"]⟩,
  ⟨"2", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "National…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"202", "Fertilis…", true, ["- rev. 196…"]⟩,
  ⟨"203", "Agricult…", true, ["- expired"]⟩,
  ⟨"21", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"22", "Agricult…", true, ["- expired"]⟩,
  ⟨"23", "Marketin…", true, ["- expired"]⟩,
  ⟨"24", "National…", true, ["- spent"]⟩,
  ⟨"25", "Headage …", true, ["- expired"]⟩,
  ⟨"26", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Housing …", true, ["- expired"]⟩,
  ⟨"29", "Housing …", true, ["- spent"]⟩,
  ⟨"3", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"30", "Queen's …", true, ["- rev. 198…"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"33", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"34", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"37", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"38", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Importat…", true, ["- expired"]⟩,
  ⟨"4", "Headage …", true, ["- expired"]⟩,
  ⟨"40", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"41", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Training…", true, ["- expired"]⟩,
  ⟨"43", "Milk Mar…", false, ["Am. - 19…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "National…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Administ…", false, []⟩,
  ⟨"47", "Non-Cont…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Aid to I…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Rate of …", true, ["- expired"]⟩,
  ⟨"50", "Parliame…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["185", "186", "187", "188", "19", "190", "193", "194", "195", "196", "197", "198", "199", "2", "200", "201", "202", "203", "22", "24", "25", "26", "28", "29", "3", "30", "32", "33", "34", "38", "4", "40", "41", "42", "43", "45", "46", "47", "49", "50"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .expired, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
