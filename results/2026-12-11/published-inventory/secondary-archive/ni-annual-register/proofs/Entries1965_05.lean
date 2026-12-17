import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Welfare …", true, ["- spent"]⟩,
  ⟨"280", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"281", "Local", true, []⟩,
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "County C…", false, []⟩,
  ⟨"284", "Land Dev…", false, ["Am.- 196…"]⟩,
  ⟨"285", "Land Dev…", false, []⟩,
  ⟨"286", "Roads (S…", false, ["Am.- 196…", "Sch. 3 i…"]⟩,
  ⟨"287", "Housing …", true, ["- spent"]⟩,
  ⟨"288", "Children…", true, ["- rev. 196…"]⟩,
  ⟨"289", "Housing …", true, ["- expired"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"30", "Dangerou…", true, ["- spent"]⟩,
  ⟨"31", "Importat…", true, ["- expired"]⟩,
  ⟨"32", "Belfast …", true, ["- spent"]⟩,
  ⟨"33", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"34", "Factorie…", true, ["- spent"]⟩,
  ⟨"35", "Examinat…", true, ["- rev. 199…"]⟩,
  ⟨"36", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"44", "Dried Mi…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"46", "Milk (Am…", true, ["- rev. reg…"]⟩,
  ⟨"47", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"48", "Petroleu…", true, []⟩,
  ⟨"49", "Local", false, []⟩,
  ⟨"5", "Health S…", true, ["- spent"]⟩,
  ⟨"50", "Local", false, []⟩,
  ⟨"51", "Local", false, []⟩,
  ⟨"52", "Local", false, []⟩,
  ⟨"53", "National…", false, ["- rev. 196…"]⟩,
  ⟨"54", "Workmen'…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .local, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .spent, .local, .local, .local, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

