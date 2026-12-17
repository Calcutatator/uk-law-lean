import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"49", "Occupati…", false, []⟩,
  ⟨"5", "Offshore…", false, []⟩,
  ⟨"50", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"51", "Contract…", false, []⟩,
  ⟨"52", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"53", "Occupati…", false, []⟩,
  ⟨"54", "Occupati…", false, []⟩,
  ⟨"55", "Mesothel…", false, []⟩,
  ⟨"56", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"57", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"58", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"59", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"6", "Withdraw…", true, []⟩,
  ⟨"60", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"61", "Rates (S…", false, []⟩,
  ⟨"62", "Public S…", false, []⟩,
  ⟨"63", "Pensions…", false, []⟩,
  ⟨"64", "Human Me…", false, []⟩,
  ⟨"65", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"66", "Welfare …", false, []⟩,
  ⟨"67", "Valuatio…", false, []⟩,
  ⟨"68", "New NAV …", false, []⟩,
  ⟨"69", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"7", "Withdraw…", true, []⟩,
  ⟨"70", "Parking …", false, []⟩,
  ⟨"71", "Parking …", false, []⟩,
  ⟨"72", "Crescent…", false, []⟩,
  ⟨"73", "Gardiner…", false, []⟩,
  ⟨"74", "Linsfort…", false, []⟩,
  ⟨"75", "U1371 (u…", false, []⟩,
  ⟨"76", "Limavady…", false, []⟩,
  ⟨"77", "Condense…", false, []⟩,
  ⟨"78", "Jam and …", false, []⟩,
  ⟨"79", "Employme…", false, []⟩,
  ⟨"8", "Educatio…", false, ["Sch. am.…"]⟩,
  ⟨"80", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"81", "Road Rac…", true, []⟩,
  ⟨"82", "Road Rac…", true, []⟩,
  ⟨"83", "Road Rac…", true, []⟩,
  ⟨"84", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "48" "49" = .lt := by decide +kernel

