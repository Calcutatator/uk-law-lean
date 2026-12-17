import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"64", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"66", "Cattle H…", true, ["- expired"]⟩,
  ⟨"67", "Transpor…", true, ["- spent"]⟩,
  ⟨"68", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"69", "Ulster S…", false, []⟩,
  ⟨"7", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"71", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"72", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Legal Ai…", false, []⟩,
  ⟨"80", "National…", true, ["- spent"]⟩,
  ⟨"81", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"82", "Civil Au…", true, ["- spent"]⟩,
  ⟨"83", "New Town…", false, []⟩,
  ⟨"84", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"90", "National…", true, ["- spent"]⟩,
  ⟨"91", "Sheep He…", true, ["- rev. 196…"]⟩,
  ⟨"92", "National…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Silage P…", true, ["- expired"]⟩,
  ⟨"94", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Ulster F…", false, []⟩,
  ⟨"98", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .local, .local, .local, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local] := by decide +kernel

example : compare "63" "64" = .lt := by decide +kernel

