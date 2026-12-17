import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Royal Ul…", false, []⟩,
  ⟨"389", "Downview…", false, []⟩,
  ⟨"39", "Farm and…", false, ["Saved - …", "Reg. 2 a…", "Regs. 3,…", "Sch. 1 a…"]⟩,
  ⟨"390", "Rathkyle…", false, []⟩,
  ⟨"391", "Westrock…", false, []⟩,
  ⟨"392", "Factorie…", false, []⟩,
  ⟨"393", "Crown Co…", false, []⟩,
  ⟨"394", "Crown Co…", false, []⟩,
  ⟨"395", "Income S…", false, ["Reg. 7 r…"]⟩,
  ⟨"396", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"397", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"398", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"399", "Roads (T…", true, []⟩,
  ⟨"4", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"40", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"400", "Level Cr…", false, []⟩,
  ⟨"401", "Taxis (S…", false, []⟩,
  ⟨"402", "Calf Pre…", false, []⟩,
  ⟨"403", "Roads (T…", true, []⟩,
  ⟨"404", "Police a…", false, []⟩,
  ⟨"405", "Compulso…", true, ["- rev. 199…"]⟩,
  ⟨"406", "Interest…", true, ["- rev. 199…"]⟩,
  ⟨"407", "Weights …", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"408", "Housing …", false, []⟩,
  ⟨"409", "Rooney R…", false, []⟩,
  ⟨"41", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Medicine…", false, []⟩,
  ⟨"411", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"412", "Judgment…", true, ["- rev. 199…"]⟩,
  ⟨"413", "Agricult…", true, ["- rev. 199…"]⟩,
  ⟨"414", "Agricult…", true, ["- rev. 199…"]⟩,
  ⟨"415", "Distille…", false, []⟩,
  ⟨"416", "Medway S…", false, []⟩,
  ⟨"417", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"418", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"419", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"42", "Housing …", false, []⟩,
  ⟨"420", "Building…", false, []⟩,
  ⟨"421", "Health a…", false, []⟩,
  ⟨"422", "Magistra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

