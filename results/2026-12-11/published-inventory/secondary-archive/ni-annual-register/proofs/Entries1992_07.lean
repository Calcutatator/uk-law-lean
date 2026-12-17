import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Road Rac…", true, []⟩,
  ⟨"352", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Prohibit…", false, []⟩,
  ⟨"355", "Annareag…", false, []⟩,
  ⟨"356", "Roads (C…", false, ["Sch. rev…"]⟩,
  ⟨"357", "Angling …", true, ["- rev. 200…"]⟩,
  ⟨"358", "Housing …", false, []⟩,
  ⟨"359", "Route C3…", false, []⟩,
  ⟨"36", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"360", "Rossnare…", false, []⟩,
  ⟨"361", "Route A2…", false, []⟩,
  ⟨"362", "Ormeau A…", false, []⟩,
  ⟨"363", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"364", "Bruslee …", false, []⟩,
  ⟨"365", "Back Str…", false, []⟩,
  ⟨"366", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Seagoe I…", false, []⟩,
  ⟨"368", "Route A4…", false, []⟩,
  ⟨"369", "Registra…", false, []⟩,
  ⟨"37", "General …", false, ["Whole Re…"]⟩,
  ⟨"370", "Vehicles…", false, []⟩,
  ⟨"371", "Magistra…", false, []⟩,
  ⟨"372", "County C…", false, ["Sch. rev…"]⟩,
  ⟨"373", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"374", "Docks (A…", true, ["- rev. 201…"]⟩,
  ⟨"375", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"376", "Assistan…", false, ["- rev. wit…"]⟩,
  ⟨"377", "Assistan…", false, ["- rev. wit…"]⟩,
  ⟨"378", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"379", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Social S…", false, ["Reg. 13 …", "Reg. 14 …", "Reg. 19 …", "Reg. 22 …", "Reg. 23 …", "Reg. 26 …", "Reg. 27 …"]⟩,
  ⟨"380", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"381", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"382", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"385", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Internat…", false, ["Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"387", "One-Way …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

