import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"19", "Order in…", true, ["- spent"]⟩,
  ⟨"190", "General …", true, ["- spent"]⟩,
  ⟨"191", "Civil Au…", true, ["- spent"]⟩,
  ⟨"192", "Transpor…", true, ["- spent"]⟩,
  ⟨"193", "County C…", true, ["- spent"]⟩,
  ⟨"194", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"196", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Health S…", true, ["- spent"]⟩,
  ⟨"199", "Civil Au…", true, ["- spent"]⟩,
  ⟨"2", "Employme…", false, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"205", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"206", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"207", "Housing …", true, ["- expired"]⟩,
  ⟨"208", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"209", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Agricult…", true, ["- expired"]⟩,
  ⟨"210", "Heating,…", true, ["- rev. 195…"]⟩,
  ⟨"211", "National…", true, ["- rev. 197…"]⟩,
  ⟨"212", "National…", true, ["- spent"]⟩,
  ⟨"22", "Inland N…", false, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"25", "Poisons …", true, ["- spent"]⟩,
  ⟨"26", "Acreage …", true, ["- expired"]⟩,
  ⟨"27", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"28", "National…", true, ["- rev. 197…"]⟩,
  ⟨"29", "High Cou…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "National…", true, ["- rev. 196…"]⟩,
  ⟨"33", "Goods Ve…", true, ["- rev. 196…"]⟩,
  ⟨"34", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"35", "Importat…", true, ["- expired"]⟩,
  ⟨"36", "Training…", true, ["- expired"]⟩,
  ⟨"37", "The Road…", true, ["- rev. 195…"]⟩,
  ⟨"38", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"40", "Accredit…", true, ["- spent"]⟩,
  ⟨"41", "Aid to I…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"43", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"44", "The Milk…", true, ["- spent"]⟩,
  ⟨"45", "Boot and…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "204", "205", "206", "207", "208", "209", "210", "211", "212", "22", "24", "25", "26", "27", "28", "29", "3", "32", "33", "34", "36", "37", "38", "40", "41", "42", "44", "45"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
