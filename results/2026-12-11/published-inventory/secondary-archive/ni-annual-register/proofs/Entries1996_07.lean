import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Curricul…", true, ["- rev. 200…"]⟩,
  ⟨"352", "Taxis (S…", true, ["- rev. 200…"]⟩,
  ⟨"353", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"355", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"356", "Jobseeke…", false, ["Reg. 17 …"]⟩,
  ⟨"357", "Jobseeke…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Social S…", false, ["Reg. 2 r…", "Reg. 7 r…", "Reg. 11 …", "Reg. 17 …", "Reg. 27 …", "Reg. 34 …", "Reg. 35 …"]⟩,
  ⟨"359", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"36", "Route C.…", false, []⟩,
  ⟨"360", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"361", "Specifie…", false, []⟩,
  ⟨"362", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Educatio…", false, ["Regs. 2,…"]⟩,
  ⟨"364", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"365", "Trunk Ro…", false, []⟩,
  ⟨"366", "Falls Ro…", false, []⟩,
  ⟨"367", "Temporar…", true, []⟩,
  ⟨"368", "Control …", false, []⟩,
  ⟨"369", "Harbour …", true, ["- rev. 200…"]⟩,
  ⟨"37", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"370", "Woodstoc…", false, []⟩,
  ⟨"371", "Woodstoc…", false, []⟩,
  ⟨"372", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"373", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"374", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"375", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"376", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"378", "Route U8…", false, []⟩,
  ⟨"379", "College …", false, ["Reg. 85A…"]⟩,
  ⟨"38", "Public U…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Route B1…", false, []⟩,
  ⟨"381", "Route A2…", false, []⟩,
  ⟨"382", "General …", false, []⟩,
  ⟨"383", "Food Lab…", false, ["- rev. wit…"]⟩,
  ⟨"384", "Food (Lo…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"385", "Bread an…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Road Rac…", true, []⟩,
  ⟨"387", "Repairs …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

