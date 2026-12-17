import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
private def catalogueNumbers : List String := ["68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "83", "84", "85", "86", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .expired] := by decide +kernel
