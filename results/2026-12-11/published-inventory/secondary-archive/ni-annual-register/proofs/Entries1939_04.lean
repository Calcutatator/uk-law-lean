import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"63", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Factorie…", true, ["- rev. 201…"]⟩,
  ⟨"66", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"67", "Factorie…", true, ["- rev.1963…"]⟩,
  ⟨"68", "Factorie…", false, []⟩,
  ⟨"69", "Factorie…", false, ["Reg. 2 r…"]⟩,
  ⟨"7", "Unemploy…", true, ["- spent"]⟩,
  ⟨"70", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"71", "Factorie…", false, ["Regs. 1,…"]⟩,
  ⟨"72", "Factorie…", false, ["Regs. 1,…", "Sch. am.…"]⟩,
  ⟨"73", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"74", "Factorie…", true, ["- rev. 201…"]⟩,
  ⟨"75", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Factorie…", false, []⟩,
  ⟨"77", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"78", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"8", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"80", "Importat…", true, ["- rev. 194…"]⟩,
  ⟨"81", "Public E…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"84", "National…", true, ["- spent"]⟩,
  ⟨"85", "Factorie…", false, []⟩,
  ⟨"86", "Hairdres…", false, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Excheque…", true, ["- rev. 195…"]⟩,
  ⟨"9", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"90", "Governme…", true, ["- rev. 195…"]⟩,
  ⟨"91", "Certific…", false, ["Am. - 19…"]⟩,
  ⟨"92", "Road and…", true, ["- expired"]⟩,
  ⟨"93", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"94", "Contribu…", true, ["- spent"]⟩,
  ⟨"95", "Factorie…", false, ["Am. - 19…"]⟩,
  ⟨"96", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Labourer…", false, []⟩,
  ⟨"98", "National…", true, ["- spent"]⟩,
  ⟨"99", "Pigs Mar…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .expired] := by decide +kernel

example : compare "62" "63" = .lt := by decide +kernel

