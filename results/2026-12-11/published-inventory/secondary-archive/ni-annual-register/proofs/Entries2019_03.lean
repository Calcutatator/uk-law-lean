import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Misuse o…", false, []⟩,
  ⟨"208", "Misuse o…", false, []⟩,
  ⟨"209", "Waterway…", false, []⟩,
  ⟨"21", "Misuse o…", false, []⟩,
  ⟨"210", "Egg and …", false, []⟩,
  ⟨"211", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"212", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"213", "Social S…", false, []⟩,
  ⟨"214", "Rehabili…", false, []⟩,
  ⟨"215", "Occupati…", false, []⟩,
  ⟨"216", "Parking …", false, []⟩,
  ⟨"217", "Roads (S…", false, []⟩,
  ⟨"218", "Official…", false, []⟩,
  ⟨"219", "Meat (Of…", false, []⟩,
  ⟨"22", "Pension …", true, ["- rev. 202…"]⟩,
  ⟨"220", "Fishery …", false, []⟩,
  ⟨"221", "Child Su…", false, []⟩,
  ⟨"222", "Child Su…", false, []⟩,
  ⟨"223", "Genetica…", false, []⟩,
  ⟨"224", "Parking …", false, []⟩,
  ⟨"225", "Ballysil…", false, []⟩,
  ⟨"226", "Ferrard …", false, []⟩,
  ⟨"227", "Official…", false, ["Reg. 4 a…", "Reg. 6 a…"]⟩,
  ⟨"228", "U7200 Ba…", false, []⟩,
  ⟨"229", "Tarry La…", false, []⟩,
  ⟨"23", "Social S…", false, []⟩,
  ⟨"230", "Plant He…", false, ["Regs. re…", "Reg. 2 r…", "Reg. 20 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …"]⟩,
  ⟨"231", "One-Way …", false, []⟩,
  ⟨"232", "Mental C…", false, []⟩,
  ⟨"233", "Crown Co…", false, []⟩,
  ⟨"234", "County C…", false, []⟩,
  ⟨"235", "Family P…", false, []⟩,
  ⟨"236", "Withdraw…", true, []⟩,
  ⟨"237", "Court of…", false, []⟩,
  ⟨"238", "Magistra…", false, []⟩,
  ⟨"239", "Galway D…", false, []⟩,
  ⟨"24", "Planning…", false, []⟩,
  ⟨"240", "Waste Re…", false, []⟩,
  ⟨"25", "Guarante…", false, []⟩,
  ⟨"26", "Judicial…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

