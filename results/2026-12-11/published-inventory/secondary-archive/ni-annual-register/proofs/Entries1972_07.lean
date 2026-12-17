import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "European…", false, ["Am.- 197…"]⟩,
  ⟨"352", "Diseases…", true, ["- rev. 197…"]⟩,
  ⟨"353", "Diseases…", false, ["- rev. 197…"]⟩,
  ⟨"354", "Criminal…", false, []⟩,
  ⟨"355", "Lead in …", true, ["- rev. 197…"]⟩,
  ⟨"356", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"357", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"358", "Census o…", false, []⟩,
  ⟨"359", "European…", false, ["Am. - 19…"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"360", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"361", "Abolitio…", true, ["- spent"]⟩,
  ⟨"362", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"363", "European…", true, ["- rev. SI …"]⟩,
  ⟨"364", "Housing …", false, []⟩,
  ⟨"365", "Housing …", false, []⟩,
  ⟨"366", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"367", "Roads (S…", false, ["Am.- 198…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"368", "Local", true, []⟩,
  ⟨"369", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"370", "Local", true, []⟩,
  ⟨"371", "Local", true, []⟩,
  ⟨"372", "Local", true, []⟩,
  ⟨"373", "Local", true, []⟩,
  ⟨"374", "Local", true, []⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Local", true, []⟩,
  ⟨"377", "Local", true, []⟩,
  ⟨"378", "No Detai…", true, []⟩,
  ⟨"379", "Firemen'…", true, ["- rev. 197…"]⟩,
  ⟨"38", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"380", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"381", "Poisons …", false, []⟩,
  ⟨"382", "Cattle H…", false, []⟩,
  ⟨"383", "Sheep He…", false, []⟩,
  ⟨"384", "Medicine…", false, []⟩,
  ⟨"39", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"4", "National…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Electric…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .local, .local, .local, .local, .local, .local, .local, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

