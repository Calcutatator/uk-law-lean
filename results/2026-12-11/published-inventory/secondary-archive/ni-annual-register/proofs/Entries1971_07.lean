import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Injury W…", false, []⟩,
  ⟨"352", "Health S…", false, []⟩,
  ⟨"353", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"354", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"355", "County C…", false, []⟩,
  ⟨"356", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"358", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"359", "Agricult…", true, ["- spent"]⟩,
  ⟨"36", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"360", "National…", true, ["- rev. 197…"]⟩,
  ⟨"361", "Local En…", false, []⟩,
  ⟨"362", "Local", true, []⟩,
  ⟨"363", "County C…", false, []⟩,
  ⟨"364", "Local", true, []⟩,
  ⟨"365", "Northern…", true, ["- expired"]⟩,
  ⟨"366", "County C…", false, []⟩,
  ⟨"367", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"368", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"369", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"370", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"371", "Local", true, []⟩,
  ⟨"372", "Shipbuil…", true, ["- rev. 201…"]⟩,
  ⟨"373", "Friendly…", false, []⟩,
  ⟨"374", "Housing …", false, []⟩,
  ⟨"375", "Housing …", false, []⟩,
  ⟨"376", "Housing …", false, []⟩,
  ⟨"377", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"378", "National…", true, ["- spent"]⟩,
  ⟨"379", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"380", "Census o…", false, []⟩,
  ⟨"381", "Census o…", false, []⟩,
  ⟨"382", "Local", true, []⟩,
  ⟨"383", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"384", "Motor Cy…", true, ["- rev. 197…"]⟩,
  ⟨"385", "Training…", true, ["- spent"]⟩,
  ⟨"386", "Gas Act …", false, []⟩,
  ⟨"387", "Health S…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

