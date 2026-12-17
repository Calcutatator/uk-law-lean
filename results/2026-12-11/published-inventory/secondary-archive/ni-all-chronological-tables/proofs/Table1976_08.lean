import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"66", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"67", "Treatmen…", false, []⟩,
  ⟨"68", "Social S…", false, []⟩,
  ⟨"69", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"7", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"70", "Skimmed …", false, []⟩,
  ⟨"71", "Valuatio…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Valuatio…", true, ["- rev. SI …"]⟩,
  ⟨"73", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Legal Ai…", false, []⟩,
  ⟨"75", "Legal Ad…", false, []⟩,
  ⟨"76", "Artifici…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Departme…", false, []⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Industri…", false, []⟩,
  ⟨"83", "Industri…", false, []⟩,
  ⟨"84", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"85", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Licence …", false, []⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Sheep He…", false, []⟩,
  ⟨"9", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"90", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Road Tra…", true, ["- spent"]⟩,
  ⟨"94", "Housing …", false, []⟩,
  ⟨"95", "Teacher …", false, []⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"98", "Social S…", false, []⟩,
  ⟨"99", "Social S…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Regs 9A,…", "Reg. 9B …", "Reg. 9C …", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 11A…", "Reg. 11B…", "Reg. 14 …", "Reg. 16 …", "Sch. 1 s…", "Sch. 1 a…"]⟩
]
private def catalogueNumbers : List String := ["66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "8", "80", "82", "83", "84", "85", "87", "89", "9", "90", "92", "93", "94", "95", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
