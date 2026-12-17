import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"282", "Footpath…", false, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Parking …", false, []⟩,
  ⟨"285", "Council …", false, []⟩,
  ⟨"286", "Producer…", false, []⟩,
  ⟨"287", "Withdraw…", true, []⟩,
  ⟨"288", "Waste Ma…", false, []⟩,
  ⟨"289", "Waste an…", false, []⟩,
  ⟨"29", "Financia…", false, []⟩,
  ⟨"290", "Public I…", false, []⟩,
  ⟨"291", "Pension …", false, []⟩,
  ⟨"292", "Marine P…", false, ["Reg. 3 a…", "Reg. 4 a…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 8 a…", "Sch. 9 a…"]⟩,
  ⟨"293", "Motor Ve…", false, []⟩,
  ⟨"294", "Charitie…", false, []⟩,
  ⟨"295", "Rates (S…", false, []⟩,
  ⟨"296", "Pensions…", true, ["- rev. 202…"]⟩,
  ⟨"297", "State Pe…", false, []⟩,
  ⟨"298", "State Pe…", false, []⟩,
  ⟨"299", "Mental C…", false, []⟩,
  ⟨"3", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"30", "Damages …", false, []⟩,
  ⟨"300", "Occupati…", false, []⟩,
  ⟨"301", "Pensions…", false, []⟩,
  ⟨"302", "Environm…", false, []⟩,
  ⟨"31", "Pharmace…", false, []⟩,
  ⟨"32", "Welfare …", false, []⟩,
  ⟨"33", "Single U…", false, []⟩,
  ⟨"34", "Insolven…", false, []⟩,
  ⟨"35", "Adam Str…", false, []⟩,
  ⟨"36", "Parking …", false, []⟩,
  ⟨"37", "Parking …", false, []⟩,
  ⟨"38", "Glebe Pa…", false, []⟩,
  ⟨"39", "Roads (S…", false, []⟩,
  ⟨"4", "Corporat…", false, []⟩,
  ⟨"40", "Mullinur…", false, []⟩,
  ⟨"41", "Century …", false, []⟩,
  ⟨"42", "Parking …", false, []⟩,
  ⟨"43", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"44", "Bus Oper…", false, []⟩,
  ⟨"45", "Educatio…", false, []⟩
]
private def catalogueNumbers : List String := ["282", "283", "284", "285", "286", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "31", "32", "33", "34", "35", "36", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .unmatchedNumber, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
