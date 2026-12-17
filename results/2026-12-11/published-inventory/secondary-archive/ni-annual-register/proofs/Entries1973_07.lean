import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Health a…", false, []⟩,
  ⟨"352", "Vehicle …", true, ["- rev. SI …"]⟩,
  ⟨"353", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Local", true, []⟩,
  ⟨"355", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"356", "National…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Local Go…", false, []⟩,
  ⟨"358", "National…", true, ["- spent"]⟩,
  ⟨"359", "Local Go…", false, []⟩,
  ⟨"36", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"360", "Health S…", false, []⟩,
  ⟨"361", "Health a…", false, ["Reg. 4 a…"]⟩,
  ⟨"362", "Road Tra…", true, ["- spent"]⟩,
  ⟨"363", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"364", "Pensions…", false, ["Am. - SI…"]⟩,
  ⟨"365", "Increase…", false, []⟩,
  ⟨"366", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"367", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"368", "Teachers…", false, []⟩,
  ⟨"369", "Payment …", true, ["- rev. 197…"]⟩,
  ⟨"37", "Local Go…", false, []⟩,
  ⟨"370", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"371", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"373", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"374", "Rates Re…", true, ["- rev. 200…"]⟩,
  ⟨"375", "Voluntar…", false, ["- rev. wit…"]⟩,
  ⟨"376", "Heating,…", false, ["Am. - 19…"]⟩,
  ⟨"377", "Equipmen…", true, ["- rev. 199…"]⟩,
  ⟨"378", "Maintain…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Voluntar…", false, ["- rev. wit…"]⟩,
  ⟨"38", "U.T.A. E…", false, []⟩,
  ⟨"380", "Voluntar…", false, ["- rev. wit…"]⟩,
  ⟨"381", "Local Go…", false, ["- rev. 198…"]⟩,
  ⟨"382", "Local", true, []⟩,
  ⟨"383", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"384", "Recreati…", true, ["- spent"]⟩,
  ⟨"385", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"386", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"387", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

