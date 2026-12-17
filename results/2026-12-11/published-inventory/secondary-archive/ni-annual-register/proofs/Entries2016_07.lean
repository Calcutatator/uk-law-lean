import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Parking …", false, ["Sch. 2 s…"]⟩,
  ⟨"352", "Parking …", false, []⟩,
  ⟨"353", "Pensions…", false, []⟩,
  ⟨"354", "Student …", false, []⟩,
  ⟨"355", "Health a…", false, []⟩,
  ⟨"356", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"357", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"358", "Parking …", false, []⟩,
  ⟨"359", "Rates (I…", false, []⟩,
  ⟨"36", "College …", false, []⟩,
  ⟨"360", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"361", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"362", "Waiting …", false, []⟩,
  ⟨"363", "Prohibit…", false, []⟩,
  ⟨"364", "Gas (Des…", false, []⟩,
  ⟨"365", "Remunera…", false, []⟩,
  ⟨"366", "Making A…", false, ["Pt. 3 am…", "Reg. 2 a…", "Reg. 2A …", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Reg. 28 …", "Reg. 30 …", "Regs. 30…", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 45A…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 i…", "Sch. 6 i…"]⟩,
  ⟨"367", "Parking …", false, []⟩,
  ⟨"368", "Bus Lane…", false, []⟩,
  ⟨"369", "Insolven…", false, []⟩,
  ⟨"37", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"370", "Derriagh…", false, []⟩,
  ⟨"371", "A1 Hills…", false, []⟩,
  ⟨"372", "Route F1…", false, []⟩,
  ⟨"373", "Sexual O…", false, ["- rev. 202…"]⟩,
  ⟨"374", "Welfare …", false, []⟩,
  ⟨"375", "Benefit …", false, []⟩,
  ⟨"376", "Social S…", false, []⟩,
  ⟨"377", "County C…", false, []⟩,
  ⟨"378", "Richmond…", false, []⟩,
  ⟨"379", "Belfast …", true, ["- rev. 201…"]⟩,
  ⟨"38", "Green Ro…", false, []⟩,
  ⟨"380", "Cycle Ro…", false, []⟩,
  ⟨"381", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"382", "Church S…", false, []⟩,
  ⟨"383", "Baronsco…", false, []⟩,
  ⟨"384", "Health a…", false, []⟩,
  ⟨"385", "Withdraw…", true, []⟩,
  ⟨"386", "Attorney…", false, []⟩,
  ⟨"387", "Justice …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

