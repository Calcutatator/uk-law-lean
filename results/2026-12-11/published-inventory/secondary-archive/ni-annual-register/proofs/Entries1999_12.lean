import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"78", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"79", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Lower Li…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Fair Emp…", false, []⟩,
  ⟨"82", "Fair Emp…", false, []⟩,
  ⟨"83", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"84", "Weights …", false, ["Reg. 2 a…"]⟩,
  ⟨"85", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"86", "Rates (R…", false, []⟩,
  ⟨"87", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Family P…", false, []⟩,
  ⟨"89", "Roads (E…", true, []⟩,
  ⟨"9", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Health a…", false, ["Regs. Ex…", "Regs. ap…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 s…", "Reg. 4 e…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"91", "Class Si…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Family H…", false, []⟩,
  ⟨"93", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"95", "Legal Ad…", false, []⟩,
  ⟨"96", "Health a…", false, []⟩,
  ⟨"97", "Medicine…", false, []⟩,
  ⟨"98", "Sex Disc…", true, ["- rev. 201…"]⟩,
  ⟨"99", "Proceeds…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "77" "78" = .lt := by decide +kernel

