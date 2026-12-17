import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"64", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"65", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"66", "Public H…", true, ["- rev. 202…"]⟩,
  ⟨"67", "Rates (R…", false, []⟩,
  ⟨"68", "Marsden …", false, []⟩,
  ⟨"69", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"7", "Bann Str…", false, []⟩,
  ⟨"70", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"71", "Social S…", false, []⟩,
  ⟨"72", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"73", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"74", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"75", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Departme…", false, []⟩,
  ⟨"78", "Potassiu…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Criminal…", false, []⟩,
  ⟨"8", "Former R…", false, []⟩,
  ⟨"80", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Road Rac…", true, []⟩,
  ⟨"82", "Royal Ul…", false, ["- rev. 199…"]⟩,
  ⟨"83", "Royal Ul…", false, ["- rev. 199…"]⟩,
  ⟨"84", "Motor Ve…", false, ["- rev. 200…"]⟩,
  ⟨"85", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…"]⟩,
  ⟨"86", "Pensions…", false, []⟩,
  ⟨"87", "Industri…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"88", "Route A2…", false, []⟩,
  ⟨"89", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"9", "Tennant …", false, []⟩,
  ⟨"90", "Social S…", false, ["Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"91", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"93", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Legal Ad…", false, ["Reg. 4 r…"]⟩,
  ⟨"95", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"97", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"98", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Optical …", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["64", "65", "66", "67", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "82", "83", "84", "85", "86", "87", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
