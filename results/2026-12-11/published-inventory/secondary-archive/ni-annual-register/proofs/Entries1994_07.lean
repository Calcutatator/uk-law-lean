import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Criminal…", false, []⟩,
  ⟨"352", "Litter (…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Route U2…", false, []⟩,
  ⟨"356", "Bus Lane…", false, []⟩,
  ⟨"357", "Medicine…", false, []⟩,
  ⟨"358", "Medicine…", false, []⟩,
  ⟨"359", "Medicine…", false, []⟩,
  ⟨"36", "Ballycol…", false, []⟩,
  ⟨"360", "Deseason…", false, []⟩,
  ⟨"361", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"362", "Chichest…", false, []⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"364", "Motor Ve…", false, ["Art. 2 r…"]⟩,
  ⟨"365", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Gas Supp…", false, []⟩,
  ⟨"368", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"369", "Remand (…", false, []⟩,
  ⟨"37", "Child Su…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Regs. 12…"]⟩,
  ⟨"370", "Social S…", false, ["Reg. 5 r…"]⟩,
  ⟨"371", "Muskett …", false, []⟩,
  ⟨"372", "Wills an…", false, []⟩,
  ⟨"373", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"374", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"375", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"376", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"377", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"378", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Maternit…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Notifica…", false, []⟩,
  ⟨"380", "Brentwoo…", false, []⟩,
  ⟨"381", "Station …", false, []⟩,
  ⟨"382", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"383", "Social F…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Pig Carc…", true, ["- rev. 201…"]⟩,
  ⟨"385", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"387", "Magistra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

