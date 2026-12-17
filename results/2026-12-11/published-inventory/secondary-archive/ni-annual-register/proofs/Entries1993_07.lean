import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Building…", false, []⟩,
  ⟨"352", "North an…", true, ["- rev. 200…"]⟩,
  ⟨"353", "South an…", true, ["- rev. 200…"]⟩,
  ⟨"354", "North Do…", true, ["- rev 1998…"]⟩,
  ⟨"355", "Down Lis…", true, ["- rev 2007…"]⟩,
  ⟨"356", "Ards Dri…", false, []⟩,
  ⟨"357", "O'Neill …", false, []⟩,
  ⟨"358", "Criminal…", false, []⟩,
  ⟨"359", "Criminal…", false, []⟩,
  ⟨"36", "Andersto…", false, []⟩,
  ⟨"360", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Road Tra…", false, []⟩,
  ⟨"362", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 r…", "Regs. 3,…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8 r…", "Regs. 9,…", "Schs. 1,…", "Sch. 1 a…"]⟩,
  ⟨"363", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 7 a…", "Schs. 1,…", "Sch. 1 a…"]⟩,
  ⟨"364", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"365", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Lifting …", true, ["- rev. 199…"]⟩,
  ⟨"367", "Medicine…", true, ["- rev.1997…"]⟩,
  ⟨"368", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"369", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"37", "Workplac…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3 s…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 13 …", "Regs. 24…", "Reg. 25A…"]⟩,
  ⟨"370", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"371", "Sales, M…", false, []⟩,
  ⟨"372", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"373", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"374", "Route C9…", false, []⟩,
  ⟨"375", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"376", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"377", "Temporar…", true, []⟩,
  ⟨"378", "Undersiz…", true, ["- rev. 200…"]⟩,
  ⟨"379", "Regulati…", false, []⟩,
  ⟨"38", "Housing …", false, []⟩,
  ⟨"380", "Beef Cat…", false, []⟩,
  ⟨"381", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"382", "Control …", true, ["- rev. 199…"]⟩,
  ⟨"383", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"384", "Offshore…", false, ["Regs. 2,…", "Reg. 4 r…", "Reg. 5 r…", "Sch. rev…"]⟩,
  ⟨"385", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Temporar…", true, []⟩,
  ⟨"387", "On-Stree…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

