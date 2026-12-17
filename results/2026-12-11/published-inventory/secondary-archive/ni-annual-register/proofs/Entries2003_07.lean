import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Social S…", false, ["Reg. 2. …"]⟩,
  ⟨"352", "Criminal…", false, []⟩,
  ⟨"353", "Food (Br…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"355", "Rehabili…", false, []⟩,
  ⟨"356", "Pharmace…", false, []⟩,
  ⟨"357", "Insolven…", false, ["Appl. wi…", "Rules 4,…"]⟩,
  ⟨"358", "Insolven…", false, ["Appl. wi…", "Rule 1 a…", "Rule 4 a…"]⟩,
  ⟨"359", "Insolven…", false, []⟩,
  ⟨"36", "Notifica…", true, ["- rev. SI …"]⟩,
  ⟨"360", "Food (Pi…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Food (Pe…", true, ["- rev. 201…"]⟩,
  ⟨"362", "Food (Ho…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Food (Fi…", true, ["- rev. 201…"]⟩,
  ⟨"364", "Stiles W…", false, []⟩,
  ⟨"365", "Time Off…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Fishing …", false, []⟩,
  ⟨"367", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 7 r…", "Reg. 8 a…"]⟩,
  ⟨"368", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"369", "Water Su…", false, []⟩,
  ⟨"37", "Public S…", false, ["Reg. 2 a…", "Reg. 5 s…", "Reg. 7 a…"]⟩,
  ⟨"370", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"371", "Motor Ve…", false, []⟩,
  ⟨"372", "Police (…", false, ["Reg. 3 r…"]⟩,
  ⟨"373", "State Pe…", false, []⟩,
  ⟨"374", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"375", "Horse Ra…", true, ["- rev. 200…"]⟩,
  ⟨"376", "Police (…", false, []⟩,
  ⟨"377", "Food (Pe…", true, ["- rev. 200…"]⟩,
  ⟨"378", "Educatio…", false, []⟩,
  ⟨"379", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"38", "Public S…", false, []⟩,
  ⟨"380", "Welfare …", false, []⟩,
  ⟨"381", "Time Off…", false, []⟩,
  ⟨"382", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"383", "Honey Re…", true, ["- rev. 201…"]⟩,
  ⟨"384", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"385", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"387", "Housing …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

