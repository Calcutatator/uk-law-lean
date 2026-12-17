import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"73", "Social S…", false, []⟩,
  ⟨"74", "Six Road…", false, []⟩,
  ⟨"75", "Road Rac…", true, []⟩,
  ⟨"76", "Road Rac…", true, []⟩,
  ⟨"77", "Road Rac…", true, []⟩,
  ⟨"78", "Road Rac…", true, []⟩,
  ⟨"79", "Road Rac…", true, []⟩,
  ⟨"8", "Motor Ve…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"82", "Health a…", false, []⟩,
  ⟨"83", "Horse Ra…", true, ["- rev. 201…"]⟩,
  ⟨"84", "Metering…", false, []⟩,
  ⟨"85", "General …", true, ["- rev. 201…"]⟩,
  ⟨"86", "Rates (S…", false, ["Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"87", "Tenancy …", false, []⟩,
  ⟨"88", "Rent Ass…", false, []⟩,
  ⟨"89", "Rent Boo…", false, []⟩,
  ⟨"9", "Motor Ve…", false, []⟩,
  ⟨"90", "Rates (T…", false, []⟩,
  ⟨"91", "Employme…", false, []⟩,
  ⟨"92", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"93", "Local Go…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…"]⟩,
  ⟨"94", "Smoke-fr…", false, ["Reg. 3 s…", "Reg. 4 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"95", "Companie…", false, []⟩,
  ⟨"96", "Victims …", false, []⟩,
  ⟨"97", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"98", "Motor Ve…", false, []⟩,
  ⟨"99", "Blood Te…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "72" "73" = .lt := by decide +kernel

