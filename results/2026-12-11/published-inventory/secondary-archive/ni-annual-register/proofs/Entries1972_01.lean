import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Medicine…", false, []⟩,
  ⟨"137", "Roads (S…", false, ["Am. - 19…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Industri…", false, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Industri…", false, []⟩,
  ⟨"141", "College …", true, ["- rev. 197…"]⟩,
  ⟨"142", "Poisons …", true, ["- spent"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Poisons …", true, ["- rev. 197…"]⟩,
  ⟨"145", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Housing …", false, []⟩,
  ⟨"147", "Industri…", false, []⟩,
  ⟨"148", "Industri…", false, []⟩,
  ⟨"149", "Industri…", false, []⟩,
  ⟨"15", "Royal Ul…", false, ["Am.- 197…"]⟩,
  ⟨"150", "Ulster C…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"152", "County C…", false, []⟩,
  ⟨"153", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"154", "Civil Ev…", true, ["- spent"]⟩,
  ⟨"155", "National…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"157", "Fireman'…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"160", "National…", true, ["- spent"]⟩,
  ⟨"161", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "Sheep Im…", true, ["- rev. 197…"]⟩,
  ⟨"164", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"165", "Royal Ul…", false, []⟩,
  ⟨"166", "Brush an…", false, []⟩,
  ⟨"167", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Licence …", false, ["Am.- 197…"]⟩,
  ⟨"17", "Rabies (…", true, ["- rev. SI …"]⟩,
  ⟨"170", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

