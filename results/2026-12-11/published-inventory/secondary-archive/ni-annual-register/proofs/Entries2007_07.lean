import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Queens R…", false, []⟩,
  ⟨"352", "Food (Su…", true, ["- rev. 201…"]⟩,
  ⟨"353", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"354", "Pig Prod…", false, []⟩,
  ⟨"355", "Environm…", false, []⟩,
  ⟨"356", "Thornhil…", false, []⟩,
  ⟨"357", "Export R…", false, ["Reg. 2 a…", "Regs. 4 …", "Regs. 5,…", "Regs. 8,…"]⟩,
  ⟨"358", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"359", "Waiting …", false, []⟩,
  ⟨"36", "Passenge…", false, ["Reg. 2 a…"]⟩,
  ⟨"360", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Less Fav…", false, ["Reg. 5 a…", "Reg. 4 a…", "Sch. 1 s…"]⟩,
  ⟨"362", "Social S…", false, []⟩,
  ⟨"363", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"364", "Export R…", false, []⟩,
  ⟨"365", "Street W…", false, []⟩,
  ⟨"366", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"367", "Roads (S…", false, ["Sch. 3 r…"]⟩,
  ⟨"368", "Shaftesb…", false, []⟩,
  ⟨"369", "B82 Kill…", false, []⟩,
  ⟨"37", "Housing …", false, []⟩,
  ⟨"370", "A2 Cloon…", false, []⟩,
  ⟨"371", "Police (…", false, []⟩,
  ⟨"372", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"373", "Medicine…", false, []⟩,
  ⟨"374", "Medicine…", false, []⟩,
  ⟨"375", "Student …", false, []⟩,
  ⟨"376", "Supreme …", false, []⟩,
  ⟨"377", "Supreme …", false, []⟩,
  ⟨"378", "County C…", false, []⟩,
  ⟨"379", "Magistra…", false, []⟩,
  ⟨"38", "Prescrib…", false, []⟩,
  ⟨"380", "Judgment…", false, []⟩,
  ⟨"381", "Family P…", false, []⟩,
  ⟨"382", "Independ…", false, ["Art. 2 r…", "Art. 3 r…", "Art. 4 r…", "Art. 5 r…", "Art. 7 r…", "Art. 8 r…"]⟩,
  ⟨"383", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"384", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"385", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"386", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"387", "Measurin…", false, ["Reg. 2A …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

