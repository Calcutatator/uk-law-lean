import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"387", "Royal Ul…", false, []⟩,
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
  ⟨"422", "Magistra…", false, []⟩,
  ⟨"423", "Social S…", false, []⟩,
  ⟨"424", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"425", "Route UR…", false, []⟩,
  ⟨"426", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Social S…", false, []⟩,
  ⟨"428", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩,
  ⟨"429", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"43", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"430", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Mullanst…", false, []⟩,
  ⟨"432", "Royal Ul…", false, []⟩
]
private def catalogueNumbers : List String := ["387", "388", "39", "392", "393", "394", "395", "396", "397", "398", "4", "40", "400", "401", "402", "404", "405", "406", "407", "408", "41", "411", "412", "413", "414", "417", "418", "419", "42", "420", "421", "422", "423", "424", "426", "427", "428", "43", "430", "432"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
