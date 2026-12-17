import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"66", "Sheep He…", false, []⟩,
  ⟨"67", "Solid Pa…", false, ["Am. - 19…"]⟩,
  ⟨"68", "Housing …", false, []⟩,
  ⟨"69", "Nurses (…", false, []⟩,
  ⟨"7", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"70", "Ulster S…", true, ["- rev. 197…"]⟩,
  ⟨"71", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"73", "Social S…", true, ["- spent"]⟩,
  ⟨"74", "Social S…", false, ["Am. - 19…", "Mod. - 1…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 s…", "Reg. 4A …", "Reg. 4B …", "Reg. 5 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 18A…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 s…", "Sch. 2 p…", "Sch. 8A …"]⟩,
  ⟨"75", "Net Maki…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"77", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Fishery …", false, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Drinking…", true, ["- rev. 199…"]⟩,
  ⟨"80", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"82", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Livestoc…", false, []⟩,
  ⟨"85", "Child Be…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"87", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"88", "Pigs (Fe…", false, []⟩,
  ⟨"89", "Suppleme…", false, []⟩,
  ⟨"9", "Electric…", false, []⟩,
  ⟨"90", "Social S…", false, []⟩,
  ⟨"91", "Child Be…", false, []⟩,
  ⟨"92", "Child Be…", true, ["- rev. 199…"]⟩,
  ⟨"93", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Social S…", false, []⟩,
  ⟨"95", "Statutor…", true, ["- rev. SI …"]⟩,
  ⟨"96", "Medicine…", true, ["- spent"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Suppleme…", false, []⟩
]
private def catalogueNumbers : List String := ["66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
