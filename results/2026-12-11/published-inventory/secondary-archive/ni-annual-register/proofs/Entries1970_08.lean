import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"70", "Roads (T…", true, ["- expired"]⟩,
  ⟨"71", "Police A…", false, []⟩,
  ⟨"72", "Transpor…", true, ["- spent"]⟩,
  ⟨"73", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"74", "Industri…", false, []⟩,
  ⟨"75", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Forestry…", false, []⟩,
  ⟨"77", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Industri…", false, []⟩,
  ⟨"79", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"8", "Electora…", true, ["- spent"]⟩,
  ⟨"80", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"83", "\"Pelican…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Egg Pack…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Teachers…", true, ["- spent"]⟩,
  ⟨"87", "Training…", true, ["- spent"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Census o…", false, []⟩,
  ⟨"9", "College …", true, ["- rev. 197…"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Miners (…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Industri…", false, []⟩,
  ⟨"95", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Attendan…", false, ["Rules 3,…"]⟩,
  ⟨"97", "Harbour …", false, []⟩,
  ⟨"98", "Royal Ul…", false, []⟩,
  ⟨"99", "Ulster S…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent] := by decide +kernel

example : compare "7" "70" = .lt := by decide +kernel

