import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"5", "Colleges…", false, []⟩,
  ⟨"50", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"52", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"53", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"54", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"55", "Radioact…", false, []⟩,
  ⟨"56", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"57", "Motor Ve…", false, []⟩,
  ⟨"58", "Mental H…", false, []⟩,
  ⟨"59", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"6", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"60", "Social S…", false, []⟩,
  ⟨"61", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"62", "Guarante…", false, []⟩,
  ⟨"63", "Companie…", false, []⟩,
  ⟨"64", "Companie…", false, []⟩,
  ⟨"65", "Companie…", false, []⟩,
  ⟨"66", "Companie…", false, []⟩,
  ⟨"67", "Companie…", false, []⟩,
  ⟨"68", "Rates (R…", false, ["Arts. 2,…"]⟩,
  ⟨"69", "Temporar…", true, []⟩,
  ⟨"7", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"70", "Register…", false, []⟩,
  ⟨"71", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"73", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"74", "Health a…", false, []⟩,
  ⟨"75", "Register…", false, []⟩,
  ⟨"76", "Register…", true, ["- rev. 200…"]⟩,
  ⟨"77", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"78", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Temporar…", true, []⟩,
  ⟨"8", "Radioact…", false, []⟩,
  ⟨"80", "Temporar…", true, []⟩,
  ⟨"81", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"82", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"83", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"84", "Building…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

