import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Firearms…", false, []⟩,
  ⟨"281", "Civil Au…", true, ["- spent"]⟩,
  ⟨"282", "National…", true, ["- rev. 197…"]⟩,
  ⟨"283", "National…", true, ["- rev. 197…"]⟩,
  ⟨"284", "Local", true, []⟩,
  ⟨"285", "Industri…", true, ["- spent"]⟩,
  ⟨"286", "Local", true, []⟩,
  ⟨"287", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"288", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Dogs and…", true, ["- rev. 197…"]⟩,
  ⟨"29", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"290", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Health S…", true, ["- spent"]⟩,
  ⟨"292", "Pager Bo…", true, ["- rev. 197…"]⟩,
  ⟨"293", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"294", "National…", false, []⟩,
  ⟨"295", "Ministry…", true, ["- spent"]⟩,
  ⟨"296", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"297", "Lands Tr…", true, ["- spent"]⟩,
  ⟨"298", "Health S…", true, ["- spent"]⟩,
  ⟨"299", "Anthrax …", false, ["Art. 3 a…", "Art. 5 s…", "Art. 9 a…"]⟩,
  ⟨"3", "Treatmen…", false, []⟩,
  ⟨"30", "Firearms…", true, ["- spent"]⟩,
  ⟨"300", "Magistra…", false, ["Am.- 197…", "Rule 2 a…"]⟩,
  ⟨"301", "Quarries…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Local", true, []⟩,
  ⟨"303", "Adoption…", true, ["- rev. 198…"]⟩,
  ⟨"304", "Movement…", true, ["- rev. 198…"]⟩,
  ⟨"305", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"306", "Legal Ai…", false, []⟩,
  ⟨"307", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"308", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"309", "Grand Ju…", false, []⟩,
  ⟨"31", "Firearms…", true, ["- rev. 199…"]⟩,
  ⟨"310", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"311", "Local", true, []⟩,
  ⟨"312", "Civil Au…", true, ["- spent"]⟩,
  ⟨"313", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"314", "Registra…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

