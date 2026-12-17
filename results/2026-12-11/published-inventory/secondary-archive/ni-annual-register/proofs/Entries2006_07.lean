import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Food (Em…", false, []⟩,
  ⟨"352", "Pensions…", false, []⟩,
  ⟨"353", "Insuranc…", false, []⟩,
  ⟨"354", "Partners…", true, ["- rev. SI …"]⟩,
  ⟨"355", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"356", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"357", "Employme…", false, []⟩,
  ⟨"358", "Gas Orde…", false, ["Reg. 15 …"]⟩,
  ⟨"359", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…", "Regs. 9,…", "Reg. 13 …"]⟩,
  ⟨"36", "Weights …", true, ["- rev. 200…"]⟩,
  ⟨"360", "Social S…", false, []⟩,
  ⟨"361", "Statutor…", false, ["Reg. 4 r…"]⟩,
  ⟨"362", "On-Stree…", false, []⟩,
  ⟨"363", "Off-Stre…", false, []⟩,
  ⟨"364", "T10 Cook…", false, []⟩,
  ⟨"365", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"366", "Teachers…", false, []⟩,
  ⟨"367", "Lower Ga…", false, []⟩,
  ⟨"368", "Criminal…", false, []⟩,
  ⟨"369", "Collecti…", false, []⟩,
  ⟨"37", "Pensions…", false, []⟩,
  ⟨"370", "Insolven…", false, []⟩,
  ⟨"371", "Consumer…", false, []⟩,
  ⟨"372", "Maternit…", false, []⟩,
  ⟨"373", "Paternit…", false, []⟩,
  ⟨"374", "Statutor…", false, []⟩,
  ⟨"375", "Prohibit…", false, []⟩,
  ⟨"376", "Penalty …", false, ["Reg. 2 r…", "Reg. 2 a…"]⟩,
  ⟨"377", "Limited …", false, []⟩,
  ⟨"378", "Students…", false, ["Reg. 15 …", "Sch. rev…"]⟩,
  ⟨"379", "Social S…", false, []⟩,
  ⟨"38", "Prohibit…", false, []⟩,
  ⟨"380", "Proposed…", false, []⟩,
  ⟨"381", "Planning…", false, []⟩,
  ⟨"382", "Planning…", false, []⟩,
  ⟨"383", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"384", "Student …", true, ["- rev. 200…"]⟩,
  ⟨"385", "Number N…", true, []⟩,
  ⟨"386", "Roads (S…", false, []⟩,
  ⟨"387", "Environm…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 45 …", "Reg. 49 …", "Reg. 53 …", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

