import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"280", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"281", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"282", "Medicine…", true, ["- spent"]⟩,
  ⟨"283", "Medicine…", false, []⟩,
  ⟨"284", "Medicine…", false, []⟩,
  ⟨"285", "Friendly…", false, ["Reg. 4 s…", "Sch. 1 a…"]⟩,
  ⟨"286", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"287", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"288", "One-Way …", false, []⟩,
  ⟨"289", "Special …", false, []⟩,
  ⟨"29", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"290", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"291", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"292", "National…", false, ["- rev. wit…"]⟩,
  ⟨"293", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"294", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Local", true, []⟩,
  ⟨"296", "Code of …", false, ["- rev. wit…"]⟩,
  ⟨"297", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Preventi…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Petty Se…", false, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Friendly…", true, ["- rev. 197…"]⟩,
  ⟨"300", "European…", true, ["- rev. 198…"]⟩,
  ⟨"301", "Health S…", false, []⟩,
  ⟨"302", "Local", true, []⟩,
  ⟨"303", "Salaries…", true, ["- rev. 197…"]⟩,
  ⟨"304", "Parliame…", false, []⟩,
  ⟨"305", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"306", "Factorie…", true, ["- spent, r…"]⟩,
  ⟨"307", "Pensions…", false, ["- rev. wit…"]⟩,
  ⟨"308", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"309", "Home Pur…", true, ["- spent"]⟩,
  ⟨"31", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"310", "M2 (Exte…", true, ["- rev. 198…"]⟩,
  ⟨"311", "Local", true, []⟩,
  ⟨"312", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"313", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"314", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

