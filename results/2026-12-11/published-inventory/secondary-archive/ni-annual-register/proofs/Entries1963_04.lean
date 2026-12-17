import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"244", "Liquid E…", true, ["- rev. 199…"]⟩,
  ⟨"245", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"248", "No Detai…", true, []⟩,
  ⟨"249", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"250", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"251", "Electora…", true, ["- spent"]⟩,
  ⟨"252", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"253", "Housing …", true, ["- expired"]⟩,
  ⟨"26", "Industri…", false, []⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Minister…", false, []⟩,
  ⟨"3", "Subsidy …", false, []⟩,
  ⟨"30", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"31", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"32", "National…", true, ["- rev. 196…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"34", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"35", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"36", "National…", true, ["- spent"]⟩,
  ⟨"37", "National…", true, ["- spent"]⟩,
  ⟨"38", "Pharmace…", true, ["- spent"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Youth Em…", true, ["- spent"]⟩,
  ⟨"41", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"42", "Roads (S…", false, []⟩,
  ⟨"43", "Training…", true, ["- expired"]⟩,
  ⟨"44", "Milk Reg…", true, ["- rev. 198…"]⟩,
  ⟨"45", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"47", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"48", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"49", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"5", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Hotel Gr…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .local, .local, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "243" "244" = .lt := by decide +kernel

