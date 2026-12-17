import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Level Cr…", false, []⟩,
  ⟨"532", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"533", "Colleges…", false, []⟩,
  ⟨"534", "Churchil…", false, []⟩,
  ⟨"535", "Route C2…", false, []⟩,
  ⟨"536", "Electric…", true, ["- rev. 201…"]⟩,
  ⟨"537", "Judicial…", false, []⟩,
  ⟨"538", "Guarante…", false, []⟩,
  ⟨"539", "Private …", false, []⟩,
  ⟨"54", "Industri…", false, []⟩,
  ⟨"540", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"541", "Statutor…", false, []⟩,
  ⟨"542", "Social S…", false, []⟩,
  ⟨"543", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"544", "Level Cr…", false, []⟩,
  ⟨"545", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"546", "Fishing …", true, ["- rev. 199…"]⟩,
  ⟨"55", "Criminal…", false, []⟩,
  ⟨"56", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"57", "Rates (R…", false, ["Art. 3 a…"]⟩,
  ⟨"58", "Hill Liv…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Fresh Me…", false, ["- rev. wit…"]⟩,
  ⟨"60", "Trunk Ro…", false, []⟩,
  ⟨"61", "Trunk Ro…", false, []⟩,
  ⟨"62", "Road Rac…", true, []⟩,
  ⟨"63", "Road Rac…", true, []⟩,
  ⟨"64", "Guarante…", false, []⟩,
  ⟨"65", "Industri…", false, ["- rev with…"]⟩,
  ⟨"66", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"67", "Unfair D…", false, ["- rev with…"]⟩,
  ⟨"68", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"69", "Health a…", false, []⟩,
  ⟨"7", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"70", "Health a…", false, ["Reg. 1 a…", "Reg. 7 a…", "Reg. 17 …"]⟩,
  ⟨"71", "State Sc…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Social S…", false, []⟩,
  ⟨"74", "Mineral …", false, []⟩,
  ⟨"75", "M1-M2 Li…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

