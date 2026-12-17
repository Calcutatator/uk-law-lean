import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"52", "Rates (R…", false, []⟩,
  ⟨"53", "General …", true, ["- rev. 199…"]⟩,
  ⟨"54", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"55", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"56", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Travelli…", false, []⟩,
  ⟨"58", "Travelli…", false, []⟩,
  ⟨"59", "Arctic F…", false, []⟩,
  ⟨"6", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"60", "Meat Ins…", false, []⟩,
  ⟨"61", "Pensions…", false, []⟩,
  ⟨"62", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Prohibit…", false, []⟩,
  ⟨"64", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"65", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"66", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Social S…", false, []⟩,
  ⟨"68", "Divis Co…", false, []⟩,
  ⟨"69", "Homes In…", false, ["- rev. wit…"]⟩,
  ⟨"7", "Police (…", false, []⟩,
  ⟨"70", "Rules of…", false, []⟩,
  ⟨"71", "Rules of…", false, []⟩,
  ⟨"72", "Teachers…", true, ["- rev.1991…"]⟩,
  ⟨"73", "Social S…", false, []⟩,
  ⟨"74", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"75", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"76", "Gaol Squ…", false, []⟩,
  ⟨"77", "Social S…", false, []⟩,
  ⟨"78", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"79", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"8", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"80", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Dental C…", true, ["- rev. 198…"]⟩,
  ⟨"82", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"83", "Unemploy…", false, []⟩,
  ⟨"84", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"85", "Legal Ai…", false, []⟩,
  ⟨"86", "Legal Ai…", false, []⟩,
  ⟨"87", "Legal Ad…", false, []⟩,
  ⟨"88", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Royal Ul…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "69", "7", "70", "71", "72", "73", "74", "75", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
