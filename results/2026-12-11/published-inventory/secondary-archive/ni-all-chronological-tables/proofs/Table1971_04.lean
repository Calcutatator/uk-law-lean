import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"273", "Aerated …", false, []⟩,
  ⟨"274", "Conveyan…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"276", "Planning…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"278", "Leasehol…", false, []⟩,
  ⟨"279", "Teachers…", true, ["- rev. 197…"]⟩,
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
  ⟨"314", "Historic…", false, []⟩,
  ⟨"315", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"316", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"317", "Mental H…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["273", "274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "313", "314", "315", "316", "317"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
