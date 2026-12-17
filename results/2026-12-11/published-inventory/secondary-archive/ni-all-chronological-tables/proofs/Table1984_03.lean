import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"276", "Child Be…", false, []⟩,
  ⟨"277", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Suppleme…", false, []⟩,
  ⟨"279", "(Appoint…", true, ["- rev. 199…"]⟩,
  ⟨"28", "St. Anne…", false, []⟩,
  ⟨"280", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"281", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"282", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"283", "Factorie…", false, ["Reg. 5 r…", "Sch. 3 r…"]⟩,
  ⟨"284", "Road Rac…", true, []⟩,
  ⟨"285", "Route C2…", false, []⟩,
  ⟨"286", "Murray's…", false, []⟩,
  ⟨"287", "Edlingha…", false, []⟩,
  ⟨"288", "Borough …", false, []⟩,
  ⟨"289", "Church R…", false, []⟩,
  ⟨"29", "Tamar St…", false, []⟩,
  ⟨"290", "Route C3…", false, []⟩,
  ⟨"291", "Game Bir…", true, ["- expired"]⟩,
  ⟨"292", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"293", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"294", "Road Rac…", true, []⟩,
  ⟨"295", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"296", "Restrict…", false, []⟩,
  ⟨"297", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"298", "Motor Ha…", false, []⟩,
  ⟨"299", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Gotha St…", false, []⟩,
  ⟨"300", "Health a…", false, ["Art. 3 a…", "Sch. am.…"]⟩,
  ⟨"301", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"302", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"303", "Medicine…", true, ["- spent"]⟩,
  ⟨"304", "Restrict…", false, []⟩,
  ⟨"305", "Road Rac…", true, []⟩,
  ⟨"306", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"308", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"309", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"31", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Homes In…", false, ["- rev. wit…"]⟩,
  ⟨"311", "Blood Te…", false, []⟩,
  ⟨"312", "Kiln Str…", false, []⟩,
  ⟨"313", "Cupar St…", false, []⟩,
  ⟨"314", "Durham S…", false, []⟩,
  ⟨"315", "Road Rac…", true, []⟩,
  ⟨"316", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Social S…", false, ["Reg. 2A …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8A …", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 12 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Pt. II A…", "Sch. 2 r…"]⟩,
  ⟨"318", "Route B8…", false, []⟩,
  ⟨"319", "King Str…", false, []⟩,
  ⟨"32", "Road Tra…", true, ["- rev. SI …"]⟩,
  ⟨"320", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"323", "Electric…", false, []⟩,
  ⟨"324", "Level Cr…", false, []⟩,
  ⟨"325", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"326", "Social S…", false, []⟩,
  ⟨"327", "Royal Ul…", false, []⟩,
  ⟨"328", "Ulster S…", false, []⟩,
  ⟨"329", "Restrict…", false, []⟩,
  ⟨"33", "Strangfo…", false, []⟩,
  ⟨"330", "Off-Stre…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["276", "277", "278", "279", "280", "281", "282", "283", "291", "292", "293", "295", "297", "298", "299", "3", "300", "301", "302", "306", "307", "308", "309", "31", "310", "311", "316", "317", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "33", "330"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
