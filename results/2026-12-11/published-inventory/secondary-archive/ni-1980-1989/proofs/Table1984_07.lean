import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"89", "Seed Pot…", false, []⟩,
  ⟨"9", "Rosevale…", false, []⟩,
  ⟨"90", "Social S…", false, ["Appl. wi…"]⟩,
  ⟨"91", "Statutor…", false, []⟩,
  ⟨"92", "Social S…", false, ["Mod. - 1…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Regs. 5-…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 31 …", "Reg. 32 …", "Reg. 37 …", "Reg. 39 …", "Reg. 43 …"]⟩,
  ⟨"93", "Industri…", false, []⟩,
  ⟨"94", "Housing …", false, []⟩,
  ⟨"95", "Parsley …", true, ["- expired"]⟩,
  ⟨"96", "Marriage…", false, []⟩,
  ⟨"97", "Road Rac…", true, ["- expired"]⟩,
  ⟨"98", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Firemen'…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["65", "66", "68", "70", "76", "77", "78", "79", "80", "81", "82", "83", "85", "86", "87", "89", "90", "91", "92", "93", "94", "95", "96", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
