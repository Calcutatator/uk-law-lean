import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"280", "Training…", true, ["- spent"]⟩,
  ⟨"281", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"282", "New Town…", false, []⟩,
  ⟨"283", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"284", "National…", true, ["- spent"]⟩,
  ⟨"285", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"286", "National…", true, ["- spent"]⟩,
  ⟨"287", "National…", true, ["- spent"]⟩,
  ⟨"288", "National…", true, ["- rev. 197…"]⟩,
  ⟨"289", "Anthrax …", false, ["Arts. 4,…"]⟩,
  ⟨"29", "Supreme …", true, ["- rev. 197…"]⟩,
  ⟨"290", "National…", true, ["- spent"]⟩,
  ⟨"291", "Housing …", false, []⟩,
  ⟨"292", "Medicine…", false, []⟩,
  ⟨"293", "Medicine…", false, []⟩,
  ⟨"294", "Medicine…", false, []⟩,
  ⟨"295", "Medicine…", false, []⟩,
  ⟨"296", "Medicine…", false, []⟩,
  ⟨"297", "Medicine…", false, []⟩,
  ⟨"298", "Medicine…", false, []⟩,
  ⟨"299", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"3", "Plants o…", false, []⟩,
  ⟨"30", "Mental P…", true, ["- rev. 198…"]⟩,
  ⟨"300", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"301", "National…", true, ["- spent"]⟩,
  ⟨"302", "Licensin…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Licensin…", true, ["- rev. 198…"]⟩,
  ⟨"304", "Fishery …", true, ["- rev. 197…"]⟩,
  ⟨"305", "Seeds Re…", true, ["- rev. 197…"]⟩,
  ⟨"306", "Teachers…", true, ["- spent"]⟩,
  ⟨"307", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"308", "Housing …", true, ["- spent"]⟩,
  ⟨"309", "Civil Au…", true, ["- spent"]⟩,
  ⟨"31", "Dangerou…", false, []⟩,
  ⟨"310", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"311", "Medicine…", false, []⟩,
  ⟨"312", "Medicine…", false, []⟩,
  ⟨"313", "National…", true, ["- rev. 197…"]⟩,
  ⟨"314", "Historic…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

