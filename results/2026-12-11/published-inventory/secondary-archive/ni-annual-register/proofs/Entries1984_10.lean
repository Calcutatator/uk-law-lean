import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"53", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Suppleme…", false, ["Saved - …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"55", "Hoists a…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Medicine…", false, []⟩,
  ⟨"57", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"58", "Traffic …", false, []⟩,
  ⟨"59", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"6", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"61", "One-Way …", false, []⟩,
  ⟨"62", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"64", "General …", true, ["- rev. 198…"]⟩,
  ⟨"65", "General …", true, ["- rev. 198…"]⟩,
  ⟨"66", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"67", "Back Str…", false, []⟩,
  ⟨"68", "Social S…", false, ["Appl. wi…", "Am. - 19…", "Mod. - 1…"]⟩,
  ⟨"69", "Restrict…", false, []⟩,
  ⟨"7", "New Lodg…", false, []⟩,
  ⟨"70", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"71", "Cupar St…", false, []⟩,
  ⟨"72", "Back Str…", false, []⟩,
  ⟨"73", "Orchardv…", false, []⟩,
  ⟨"74", "Route C2…", false, []⟩,
  ⟨"75", "Kenbaan …", false, []⟩,
  ⟨"76", "Traffic …", true, ["- spent"]⟩,
  ⟨"77", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"78", "Child Be…", false, []⟩,
  ⟨"79", "Suppleme…", false, []⟩,
  ⟨"8", "Donegall…", false, []⟩,
  ⟨"80", "Social S…", false, []⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Legal Ad…", false, []⟩,
  ⟨"83", "Definiti…", false, []⟩,
  ⟨"84", "Restrict…", false, []⟩,
  ⟨"85", "Capacity…", true, ["- rev. 199…"]⟩,
  ⟨"86", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"87", "Motor Ha…", false, ["Bye-Laws…"]⟩,
  ⟨"88", "Route C2…", false, []⟩,
  ⟨"89", "Seed Pot…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "52" "53" = .lt := by decide +kernel

