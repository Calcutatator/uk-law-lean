import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"62", "School H…", true, ["- spent"]⟩,
  ⟨"63", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"64", "National…", true, ["- rev. 196…"]⟩,
  ⟨"65", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"66", "National…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"70", "Roads (S…", false, ["Am. - 19…", "Sch. 2 r…"]⟩,
  ⟨"71", "Swine Fe…", true, ["- rev. 196…"]⟩,
  ⟨"72", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Fabrics …", false, []⟩,
  ⟨"76", "Superann…", false, []⟩,
  ⟨"77", "Agricult…", false, []⟩,
  ⟨"78", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Jurors' …", true, ["- rev. 197…"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Poisons …", true, ["- spent"]⟩,
  ⟨"86", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"87", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Housing …", true, ["- spent"]⟩,
  ⟨"89", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"9", "National…", true, ["- rev. 196…"]⟩,
  ⟨"90", "Wild Bir…", false, []⟩,
  ⟨"91", "Meat Exa…", true, ["- rev. 196…"]⟩,
  ⟨"92", "National…", true, ["- rev. 196…"]⟩,
  ⟨"93", "National…", false, ["- rev. wit…"]⟩,
  ⟨"94", "National…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Road Tra…", true, ["- spent"]⟩,
  ⟨"97", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"98", "Poultry …", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "61" "62" = .lt := by decide +kernel

