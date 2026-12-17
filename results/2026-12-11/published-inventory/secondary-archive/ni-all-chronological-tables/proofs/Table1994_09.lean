import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"54", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"55", "Educatio…", false, []⟩,
  ⟨"56", "Rates (R…", false, []⟩,
  ⟨"57", "Health a…", false, []⟩,
  ⟨"58", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Milk Mar…", false, []⟩,
  ⟨"6", "Notifica…", true, ["- rev. SI …"]⟩,
  ⟨"60", "Milk Mar…", false, []⟩,
  ⟨"61", "Temporar…", true, []⟩,
  ⟨"62", "Health a…", false, []⟩,
  ⟨"63", "Health a…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"64", "Health a…", false, ["Sch. am.…"]⟩,
  ⟨"65", "Health a…", false, ["Sch. 10 …", "Sch. 11 …", "Sch. 13 …", "Sch. 12 …", "Sch. 16 …", "Sch. 17 …", "Sch. 20 …"]⟩,
  ⟨"66", "Health a…", false, []⟩,
  ⟨"67", "Mater In…", true, ["- rev. 200…"]⟩,
  ⟨"68", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"69", "Guarante…", false, []⟩,
  ⟨"7", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"70", "Temporar…", true, []⟩,
  ⟨"71", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"74", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"75", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"78", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Social S…", false, []⟩,
  ⟨"8", "Redundan…", false, []⟩,
  ⟨"80", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"81", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"82", "Statutor…", false, []⟩,
  ⟨"83", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"84", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"85", "Homes In…", true, ["- rev. 199…"]⟩,
  ⟨"86", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"87", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"88", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"89", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"9", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Interest…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Compulso…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["54", "55", "56", "57", "58", "59", "6", "60", "62", "63", "64", "65", "66", "67", "68", "69", "7", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
