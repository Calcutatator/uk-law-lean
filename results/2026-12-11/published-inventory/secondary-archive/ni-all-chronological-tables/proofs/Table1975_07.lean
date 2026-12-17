import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"5", "Rates (R…", true, ["- expired"]⟩,
  ⟨"50", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"51", "National…", false, ["Reg. 3 a…", "Sch. add…"]⟩,
  ⟨"52", "Magistra…", false, ["Am. - 19…", "Rule 15 …", "Sch. am.…"]⟩,
  ⟨"53", "Misuse o…", false, []⟩,
  ⟨"54", "Fish and…", false, ["Am. - 19…"]⟩,
  ⟨"55", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Housing …", false, []⟩,
  ⟨"58", "Magistra…", false, ["Am. - 19…", "Sch. am.…"]⟩,
  ⟨"59", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"6", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"60", "Social S…", false, []⟩,
  ⟨"61", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"62", "Peripate…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Royal Ul…", false, ["Regs. 8 …"]⟩,
  ⟨"65", "Ulster S…", false, []⟩,
  ⟨"66", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"67", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"69", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"7", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"70", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"71", "Social S…", false, []⟩,
  ⟨"72", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Medicine…", false, []⟩,
  ⟨"74", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"75", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"76", "College …", true, ["- rev. 198…"]⟩,
  ⟨"77", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"78", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"79", "Legal Ad…", false, []⟩,
  ⟨"8", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Legal Ai…", false, []⟩,
  ⟨"81", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"82", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Voluntar…", true, ["- rev. 199…"]⟩,
  ⟨"84", "Voluntar…", true, ["- rev. 199…"]⟩,
  ⟨"85", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Social S…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
