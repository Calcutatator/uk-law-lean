import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "Maintena…", true, ["- rev. 198…"]⟩,
  ⟨"284", "Office a…", false, []⟩,
  ⟨"285", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"286", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Welfare …", false, []⟩,
  ⟨"29", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Compress…", false, ["Art. 1A …"]⟩,
  ⟨"291", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"292", "Unsolici…", false, []⟩,
  ⟨"293", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Price Ma…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"297", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Land Reg…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"30", "Petty Se…", true, ["- rev. 198…"]⟩,
  ⟨"300", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"301", "Social S…", false, []⟩,
  ⟨"302", "Social S…", true, ["- spent"]⟩,
  ⟨"303", "Social S…", false, ["Mod. - 1…", "Varied -…", "Appl. wi…"]⟩,
  ⟨"304", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"305", "Industri…", false, []⟩,
  ⟨"306", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"307", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"308", "Herring …", false, []⟩,
  ⟨"309", "Local", true, []⟩,
  ⟨"31", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"311", "Ready-ma…", true, ["- rev. 198…"]⟩,
  ⟨"312", "Sugar Co…", true, ["- rev. 198…"]⟩,
  ⟨"313", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"315", "College …", true, ["- rev. 198…"]⟩,
  ⟨"316", "Local", true, []⟩,
  ⟨"317", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Belfast …", false, ["Sch. 1 s…"]⟩,
  ⟨"320", "Motor Ca…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Motor Ve…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "297", "298", "299", "3", "30", "301", "302", "303", "304", "305", "306", "307", "308", "31", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32", "320", "321"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
