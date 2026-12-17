import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"43", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"44", "Bus Oper…", false, []⟩,
  ⟨"45", "Educatio…", false, []⟩,
  ⟨"46", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"47", "Health P…", false, []⟩,
  ⟨"48", "Marriage…", false, []⟩,
  ⟨"49", "Withdraw…", true, []⟩,
  ⟨"5", "Financia…", false, ["Sch. am.…"]⟩,
  ⟨"50", "Rates (R…", false, []⟩,
  ⟨"51", "Rates (S…", false, []⟩,
  ⟨"52", "Domestic…", false, []⟩,
  ⟨"53", "Withdraw…", true, []⟩,
  ⟨"54", "Environm…", false, []⟩,
  ⟨"55", "Withdraw…", true, []⟩,
  ⟨"56", "Withdraw…", true, []⟩,
  ⟨"57", "Domestic…", false, []⟩,
  ⟨"58", "Clearway…", false, []⟩,
  ⟨"59", "Domestic…", false, []⟩,
  ⟨"6", "Health P…", false, []⟩,
  ⟨"60", "Narrow W…", false, []⟩,
  ⟨"61", "Newry Ri…", false, []⟩,
  ⟨"62", "Social S…", false, []⟩,
  ⟨"63", "Licensin…", false, []⟩,
  ⟨"64", "Foreglen…", false, []⟩,
  ⟨"65", "Parole C…", false, []⟩,
  ⟨"66", "Vennel, …", false, []⟩,
  ⟨"67", "Public S…", false, []⟩,
  ⟨"68", "Marine L…", false, []⟩,
  ⟨"69", "Pension …", true, ["- rev. 202…"]⟩,
  ⟨"7", "Parking …", false, []⟩,
  ⟨"70", "Building…", false, []⟩,
  ⟨"71", "Building…", false, []⟩,
  ⟨"72", "Public I…", false, []⟩,
  ⟨"73", "Judicial…", false, []⟩,
  ⟨"74", "Proceeds…", false, []⟩,
  ⟨"75", "Educatio…", false, []⟩,
  ⟨"76", "Rates (E…", false, []⟩,
  ⟨"77", "Rates (T…", false, []⟩,
  ⟨"78", "Licensin…", false, []⟩,
  ⟨"79", "Licensin…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "42" "43" = .lt := by decide +kernel

