import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Local", true, []⟩,
  ⟨"208", "National…", true, ["- spent"]⟩,
  ⟨"209", "Electric…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "National…", true, ["- spent"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Removal …", true, ["- spent"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Feeding …", true, ["- spent"]⟩,
  ⟨"26", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"27", "Agricult…", true, ["- expired"]⟩,
  ⟨"28", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"29", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Horticul…", true, ["- rev. 194…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Local Go…", true, ["- spent"]⟩,
  ⟨"32", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"33", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"34", "Boiling …", true, ["- rev. 196…"]⟩,
  ⟨"35", "Foot and…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"40", "Feeding …", true, ["- spent"]⟩,
  ⟨"41", "Belfast …", true, ["- spent"]⟩,
  ⟨"42", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"43", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"44", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Governme…", true, ["- rev. 194…"]⟩,
  ⟨"47", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Scabies …", true, ["- spent"]⟩,
  ⟨"49", "National…", true, ["- expired"]⟩,
  ⟨"5", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"50", "National…", true, ["- expired"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Building…", true, ["- spent"]⟩,
  ⟨"53", "Contribu…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .spent, .local, .spent, .local, .spent, .local, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .local, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .expired, .local, .spent, .expired] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

