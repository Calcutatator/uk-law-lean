import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"19", "Electora…", false, ["- rev. 196…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Superann…", false, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Registry…", false, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Statutor…", false, ["- rev. wit…"]⟩,
  ⟨"196", "Housing …", true, ["- expired"]⟩,
  ⟨"197", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"198", "Poison L…", true, ["- spent"]⟩,
  ⟨"199", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"2", "Agricult…", false, ["- rev. 196…"]⟩,
  ⟨"20", "Tubercul…", false, ["- rev. 195…"]⟩,
  ⟨"200", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"201", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Nurses R…", true, []⟩,
  ⟨"203", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"204", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"206", "National…", true, ["- spent"]⟩,
  ⟨"207", "Superann…", false, []⟩,
  ⟨"208", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"209", "O. appoi…", false, []⟩,
  ⟨"21", "Swine Fe…", false, ["- rev. 195…"]⟩,
  ⟨"210", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"211", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"214", "General …", true, ["- rev. 196…"]⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"217", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Roads (S…", false, ["Am. - 19…"]⟩,
  ⟨"23", "Compulso…", false, ["- rev. 195…"]⟩,
  ⟨"24", "Rate of …", false, ["- rev. 195…"]⟩,
  ⟨"25", "Importat…", false, ["- expired"]⟩,
  ⟨"26", "Accredit…", false, ["- suspende…"]⟩,
  ⟨"27", "Local", false, []⟩,
  ⟨"28", "Aid to I…", false, ["- rev. 195…"]⟩,
  ⟨"29", "Motor Ve…", false, ["- rev. 196…"]⟩,
  ⟨"3", "Road Veh…", false, ["- rev. 197…"]⟩,
  ⟨"30", "Intermed…", false, ["- rev. 195…"]⟩,
  ⟨"31", "Primary …", false, ["- rev. No.…"]⟩,
  ⟨"32", "National…", false, ["Appl. wi…", "Mod. - 1…", "Arts. 2,…", "Art. 23 …", "Art. 25 …", "Sch. - a…"]⟩,
  ⟨"33", "Training…", true, ["- expired"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "O. Amdt.…", true, ["- rev. 197…"]⟩,
  ⟨"36", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Pensions…", false, ["- rev. 197…"]⟩,
  ⟨"40", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"41", "Technica…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["19", "191", "193", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "216", "217", "22", "26", "28", "29", "3", "31", "32", "33", "35", "36", "4", "41"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
