import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Habitat …", false, []⟩,
  ⟨"352", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"353", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"356", "One-Way …", false, []⟩,
  ⟨"357", "Moylinn …", false, []⟩,
  ⟨"358", "Prescrip…", false, ["Art. 1 r…", "Art. 8 a…", "Art. 12F…"]⟩,
  ⟨"359", "Medicine…", false, []⟩,
  ⟨"36", "Industri…", false, []⟩,
  ⟨"360", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"361", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"362", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"363", "Royal Ul…", false, []⟩,
  ⟨"364", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"365", "Motor Ha…", false, ["Sch. sub…"]⟩,
  ⟨"366", "Noise Ac…", false, []⟩,
  ⟨"367", "Certific…", false, ["Reg. 8 r…"]⟩,
  ⟨"368", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"369", "Road Tra…", false, ["Sch. 1 r…", "Sch. 1 a…"]⟩,
  ⟨"37", "Pensions…", false, []⟩,
  ⟨"370", "Road Tra…", false, []⟩,
  ⟨"371", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"372", "Road Tra…", false, []⟩,
  ⟨"373", "Road Tra…", false, []⟩,
  ⟨"374", "Road Tra…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Sch. 1 a…"]⟩,
  ⟨"375", "Motor Ca…", false, []⟩,
  ⟨"376", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"377", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"378", "Fertilis…", false, []⟩,
  ⟨"379", "Bovines …", true, ["- rev. 199…"]⟩,
  ⟨"38", "Personal…", false, []⟩,
  ⟨"380", "General …", true, ["- rev. 200…"]⟩,
  ⟨"381", "Pharmace…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 s…", "Reg. 4A …", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 12B…", "Reg. 12C…", "Reg. 13A…", "Reg. 14 …", "Reg. 16 …", "Reg. 18 …", "Sch. 2 P…", "Sch. 2 a…", "Sch. 2 r…", "Sch 3 am…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"382", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"383", "Motor Ve…", false, []⟩,
  ⟨"384", "Road Tra…", false, []⟩,
  ⟨"385", "Employme…", false, []⟩,
  ⟨"386", "Traffic …", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 14 …", "Reg. 21 …", "Reg. 25A…", "Reg. 25B…", "Reg. 30 …", "Reg. 32 …", "Reg. 33 …", "Reg. 37 …", "Reg. 37A…", "Reg. 38 …", "Reg. 38A…", "Reg. 40 …", "Reg. 43 …", "Reg. 44 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Schs. 3 …", "Sch. 4 a…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 7 P…", "Sch. 8 a…", "Sch. 8 r…", "Sch. 9 a…", "Sch. 12 …", "Sch. 15,…", "Sch. 16 …", "Sch. 17 …"]⟩,
  ⟨"387", "Health a…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

