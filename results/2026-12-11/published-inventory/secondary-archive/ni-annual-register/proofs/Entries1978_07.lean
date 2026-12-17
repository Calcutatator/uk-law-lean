import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"352", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"353", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"354", "Option M…", true, ["- rev. 197…"]⟩,
  ⟨"355", "Prohibit…", true, ["- spent"]⟩,
  ⟨"356", "Northern…", true, ["- Expired"]⟩,
  ⟨"357", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"358", "Royal Ul…", false, []⟩,
  ⟨"359", "Ulster S…", false, []⟩,
  ⟨"36", "Medicine…", false, []⟩,
  ⟨"360", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"361", "Code of …", false, ["- rev with…"]⟩,
  ⟨"362", "Industri…", false, []⟩,
  ⟨"363", "Legal Ai…", false, []⟩,
  ⟨"364", "Local", true, []⟩,
  ⟨"365", "Chronica…", false, []⟩,
  ⟨"366", "Milk Mar…", false, []⟩,
  ⟨"367", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Transpla…", true, ["- rev. 198…"]⟩,
  ⟨"369", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Medicine…", false, []⟩,
  ⟨"370", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"372", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"373", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"374", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"376", "Magistra…", false, ["Sch. am …", "Rule 2 a…", "Rule 9 r…", "Rules 11…"]⟩,
  ⟨"377", "Family L…", false, []⟩,
  ⟨"378", "County C…", false, ["Am. - 19…", "Am. with…", "Form Nos…"]⟩,
  ⟨"379", "Blood Te…", false, ["Am.- 198…", "Reg. 2 a…", "Reg. 2 c…", "Reg. 3 -…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 13 …", "Sch. 1 a…", "Sch. 1 F…", "Sch. 2 r…"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"380", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"381", "Local", true, []⟩,
  ⟨"382", "Local", true, []⟩,
  ⟨"383", "Local", true, []⟩,
  ⟨"384", "Health a…", false, []⟩,
  ⟨"385", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"386", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"387", "Social S…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .local, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

