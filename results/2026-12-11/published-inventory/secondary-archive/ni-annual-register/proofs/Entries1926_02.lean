import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"60", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Marketin…", true, ["- rev. 192…"]⟩,
  ⟨"65", "Arms and…", true, ["- spent"]⟩,
  ⟨"66", "Drainage…", true, ["- spent"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Landing …", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Peat Mos…", true, ["- rev. 193…"]⟩,
  ⟨"71", "General …", true, ["- expired"]⟩,
  ⟨"72", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Intoxica…", true, ["- expired"]⟩,
  ⟨"76", "Public E…", true, ["- spent"]⟩,
  ⟨"77", "Teachers…", true, ["- spent"]⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Unemploy…", true, ["- spent"]⟩,
  ⟨"84", "Educatio…", true, ["- supersed…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Grinding…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", false, []⟩,
  ⟨"93", "Local", false, []⟩,
  ⟨"94", "Local", false, []⟩,
  ⟨"95", "Swine Fe…", false, ["- rev. 200…"]⟩,
  ⟨"96", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .expired, .local, .revocationRecorded, .spent, .spent, .local, .local, .revocationRecorded, .local, .revocationRecorded, .expired, .revocationRecorded, .local, .local, .expired, .spent, .spent, .local, .local, .local, .local, .local, .local, .spent, .italicWithoutClassifiedEnding, .local, .local, .local, .revocationRecorded, .local, .expired, .local, .local, .local, .local, .local, .revocationRecorded, .local] := by decide +kernel

example : compare "6" "60" = .lt := by decide +kernel

