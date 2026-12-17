import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Parking …", false, []⟩,
  ⟨"424", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"425", "Fluorina…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5A …", "Reg. 6 s…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …", "Reg. 23 …", "Reg. 24 …", "Reg. 27 …", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 s…"]⟩,
  ⟨"43", "Goods Ve…", false, []⟩,
  ⟨"44", "Local Go…", false, ["Reg. 2 a…", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 27 …", "Reg. 33 …"]⟩,
  ⟨"45", "Water Fr…", true, ["- rev. 201…"]⟩,
  ⟨"46", "Rates (O…", false, []⟩,
  ⟨"47", "Rates (E…", true, ["- rev. 201…"]⟩,
  ⟨"48", "Rates (T…", false, ["Art. 2 r…"]⟩,
  ⟨"49", "Planning…", false, ["Sch. 2 a…"]⟩,
  ⟨"5", "Motor Ve…", false, []⟩,
  ⟨"50", "Attorney…", false, []⟩,
  ⟨"51", "Attorney…", false, []⟩,
  ⟨"52", "Social S…", false, []⟩,
  ⟨"53", "Misuse o…", false, []⟩,
  ⟨"54", "Misuse o…", false, []⟩,
  ⟨"55", "Inquiry …", false, []⟩,
  ⟨"56", "Health a…", false, []⟩,
  ⟨"57", "Child Ma…", false, []⟩,
  ⟨"58", "Planning…", false, []⟩,
  ⟨"59", "One-Way …", false, []⟩,
  ⟨"6", "Motor Ve…", false, []⟩,
  ⟨"60", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"61", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"62", "Planning…", false, ["Reg. 14 …", "Sch. am.…"]⟩,
  ⟨"63", "Planning…", false, []⟩,
  ⟨"64", "Pneumoco…", false, []⟩,
  ⟨"65", "Mesothel…", false, []⟩,
  ⟨"66", "Planning…", false, ["Sch. 3 a…"]⟩,
  ⟨"67", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"68", "Local Go…", false, ["Reg. 2 a…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"69", "Teachers…", false, []⟩,
  ⟨"7", "Firefigh…", false, []⟩,
  ⟨"70", "Planning…", false, ["Art. 7 a…", "Sch. am.…"]⟩,
  ⟨"71", "Planning…", false, ["Reg. 5 a…", "Reg. 5A …", "Sch. am.…"]⟩,
  ⟨"72", "Planning…", false, ["Sch. 3 a…", "Sch. 3 s…"]⟩,
  ⟨"73", "Planning…", false, ["Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"74", "Planning…", false, ["Regs. re…", "Reg. 2 a…", "Reg. 27 …", "Reg. 37 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"75", "Rates (R…", false, []⟩,
  ⟨"76", "Judicial…", false, ["Regs. re…", "Regs. mo…", "Reg. 2 a…", "Reg. 17 …", "Reg. 38A…", "Reg. 41 …", "Reg. 49 …", "Reg. 52 …", "Reg. 55 …", "Reg. 56 …", "Reg. 59 …", "Reg. 60 …", "Reg. 61 …", "Reg. 64 …", "Reg. 65 …", "Reg. 97 …", "Reg. 100…", "Reg. 110…", "Reg. 119…", "Reg. 120…", "Reg. 121…", "Reg. 122…", "Reg. 124…", "Reg. 126…", "Reg. 144…", "Reg. 150…", "Reg. 151…", "Reg. 153…", "Reg. 154…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

