import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Mesothel…", false, []⟩,
  ⟨"352", "Pneumoco…", false, []⟩,
  ⟨"353", "Mesothel…", false, ["Reg. 4 a…", "Regs. 4A…", "Reg. 6 a…"]⟩,
  ⟨"354", "Mesothel…", false, ["Sch. am.…", "Sch. sub…"]⟩,
  ⟨"355", "Social S…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Sch. 1 a…"]⟩,
  ⟨"356", "Statutor…", false, []⟩,
  ⟨"357", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"358", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"359", "Zoonoses…", true, ["- rev. 201…"]⟩,
  ⟨"36", "Trunk Ro…", false, []⟩,
  ⟨"360", "Police S…", false, []⟩,
  ⟨"361", "Magistra…", false, []⟩,
  ⟨"362", "Magistra…", false, []⟩,
  ⟨"363", "Magistra…", false, []⟩,
  ⟨"364", "Personal…", false, []⟩,
  ⟨"365", "Pensions…", false, ["Reg. 4 r…", "Sch. rev…"]⟩,
  ⟨"366", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"367", "Extingui…", false, []⟩,
  ⟨"368", "Control …", false, ["Art. 1 a…", "Art. 2 s…"]⟩,
  ⟨"369", "On-Stree…", false, []⟩,
  ⟨"37", "Zootechn…", true, ["- rev. 201…"]⟩,
  ⟨"370", "Occupati…", false, []⟩,
  ⟨"371", "Housing …", false, []⟩,
  ⟨"372", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"373", "Producer…", false, []⟩,
  ⟨"374", "Maternit…", false, []⟩,
  ⟨"375", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"376", "Grammar …", false, []⟩,
  ⟨"377", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"378", "Housing …", false, []⟩,
  ⟨"379", "Companie…", false, []⟩,
  ⟨"38", "Bluetong…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Rural De…", false, ["- rev. wit…"]⟩,
  ⟨"381", "New Fire…", false, []⟩,
  ⟨"382", "Firefigh…", false, []⟩,
  ⟨"383", "Criminal…", false, []⟩,
  ⟨"384", "Kernan G…", false, []⟩,
  ⟨"385", "Dunhugh …", false, []⟩,
  ⟨"386", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Motor Ve…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

