import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Energy P…", false, ["Sch. am.…"]⟩,
  ⟨"280", "Plantati…", false, []⟩,
  ⟨"281", "Prohibit…", false, []⟩,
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
  ⟨"42", "Parking …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

