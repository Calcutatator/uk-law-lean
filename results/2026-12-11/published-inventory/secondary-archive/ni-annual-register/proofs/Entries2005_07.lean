import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Educatio…", false, ["Reg. 4 r…"]⟩,
  ⟨"352", "Planning…", false, []⟩,
  ⟨"353", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"354", "Medicine…", false, []⟩,
  ⟨"355", "Medicine…", false, []⟩,
  ⟨"356", "Food Hyg…", true, ["- rev. 200…"]⟩,
  ⟨"357", "Occupati…", false, []⟩,
  ⟨"358", "Clowney …", false, []⟩,
  ⟨"359", "Misuse o…", false, []⟩,
  ⟨"36", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"360", "Misuse o…", false, []⟩,
  ⟨"361", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"362", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"364", "Pension …", false, ["Reg. 2 r…"]⟩,
  ⟨"365", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Moneymor…", false, []⟩,
  ⟨"367", "Educatio…", false, []⟩,
  ⟨"368", "Health a…", false, []⟩,
  ⟨"369", "General …", false, []⟩,
  ⟨"37", "Social S…", false, []⟩,
  ⟨"370", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"371", "Special …", false, []⟩,
  ⟨"372", "Marketin…", true, ["- rev. 201…"]⟩,
  ⟨"373", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"374", "Income-r…", true, ["- rev. 200…"]⟩,
  ⟨"375", "Pensions…", false, []⟩,
  ⟨"376", "Industri…", true, ["- rev. 202…"]⟩,
  ⟨"377", "Occupati…", false, []⟩,
  ⟨"378", "Pensions…", false, ["Reg. 5 s…", "Reg. 15 …"]⟩,
  ⟨"379", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"38", "Renewabl…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"381", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 5 m…", "Reg. 7 a…", "Reg. 8A …", "Reg. 8 a…", "Reg. 11 …"]⟩,
  ⟨"382", "Criminal…", false, []⟩,
  ⟨"383", "Age-Rela…", false, ["Appl. wi…"]⟩,
  ⟨"384", "Educatio…", false, ["Regs. 5 …"]⟩,
  ⟨"385", "Honey (A…", true, ["- rev. 201…"]⟩,
  ⟨"386", "Travelli…", false, []⟩,
  ⟨"387", "Occupati…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 3 r…", "Reg. 6 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

