import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"352", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"353", "Control …", false, ["Arts. 2,…", "Sch. rev…"]⟩,
  ⟨"354", "Route U2…", false, []⟩,
  ⟨"355", "Route C3…", false, []⟩,
  ⟨"356", "Cashel D…", false, []⟩,
  ⟨"357", "Queen's …", false, []⟩,
  ⟨"358", "Child Su…", false, ["Art. 2 a…", "Sch. Pt.…"]⟩,
  ⟨"359", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"36", "Guarante…", false, []⟩,
  ⟨"360", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"361", "Child Be…", false, []⟩,
  ⟨"362", "Sharing …", false, ["Pt. 1 an…", "Pt. 2 an…", "Pt. 3 in…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"363", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"364", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"365", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"366", "Social S…", false, ["Regs. 1,…", "Sch. 3 r…"]⟩,
  ⟨"367", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"368", "Occupati…", false, []⟩,
  ⟨"369", "Social S…", false, ["Reg. 2 a…", "Regs. 11…"]⟩,
  ⟨"37", "Jobseeke…", false, []⟩,
  ⟨"370", "Prohibit…", false, []⟩,
  ⟨"371", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"372", "Back Str…", false, []⟩,
  ⟨"373", "Employme…", false, []⟩,
  ⟨"374", "Child Su…", false, ["Art. 2 r…"]⟩,
  ⟨"375", "Ionising…", false, ["Reg. 4 a…", "Reg. 6 a…", "Reg. 35 …", "Reg. 35A…", "Reg. 36 …", "Reg. 41 …", "Sch. 4 a…", "Sch. 10 …"]⟩,
  ⟨"376", "Fire Ser…", false, []⟩,
  ⟨"377", "Social S…", false, []⟩,
  ⟨"378", "Loading …", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"379", "Individu…", false, ["Reg. 4 a…"]⟩,
  ⟨"38", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Route B2…", false, []⟩,
  ⟨"382", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"383", "On-Stree…", false, ["Art. 1 a…", "Art. 2 a…", "Art. 4 a…", "Art. 6 s…", "Art. 10 …", "Art. 11 …", "Art. 12 …", "Art. 15 …", "Arts. 16…", "Art. 19 …", "Art. 20 …", "Sch. sub…", "Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"384", "Off-Stre…", false, ["Specifie…", "Art. 2 a…", "Art. 2 s…", "Art. 6A …", "Art. 8 s…", "Arts. 8A…", "Art. 9 s…", "Art. 10 …", "Art. 11 …", "Art, 11,…", "Art. 12 …", "Art. 13 …", "Art. 14 …", "Art. 19 …", "Art. 25 …", "Art. 28 …", "Pt. 4 re…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 s…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Schs. 3,…", "Sch. 4 a…", "Sch. 4 s…"]⟩,
  ⟨"385", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Northern…", true, ["- rev. 200…"]⟩,
  ⟨"387", "Criminal…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

