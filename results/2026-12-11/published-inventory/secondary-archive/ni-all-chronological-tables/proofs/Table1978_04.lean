import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"277", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"278", "Local", true, []⟩,
  ⟨"279", "Ulster P…", false, []⟩,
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
  ⟨"314", "Local", true, []⟩,
  ⟨"315", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"317", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Local", true, []⟩,
  ⟨"319", "Motor Ha…", false, []⟩,
  ⟨"32", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Retail B…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["277", "279", "28", "280", "281", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "296", "297", "298", "299", "30", "300", "301", "303", "304", "305", "306", "307", "308", "309", "31", "310", "312", "313", "315", "316", "317", "319", "32", "320"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
