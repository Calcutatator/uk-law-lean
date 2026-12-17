import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"290", "Companie…", false, []⟩,
  ⟨"291", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"292", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"293", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"294", "Insolven…", false, []⟩,
  ⟨"295", "Banks (A…", false, ["Art. 2 a…", "Art. 3 r…", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"296", "Departme…", false, []⟩,
  ⟨"297", "Penalty …", false, []⟩,
  ⟨"298", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Montgome…", false, []⟩,
  ⟨"3", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Vehicle …", false, []⟩,
  ⟨"300", "Insolven…", false, []⟩,
  ⟨"301", "Insolven…", false, ["Appl. wi…", "Sch. am.…"]⟩,
  ⟨"302", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"304", "Blue Ear…", false, []⟩,
  ⟨"305", "Zoonoses…", false, ["Art. 4 a…", "Art. 10 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"306", "Control …", false, []⟩,
  ⟨"307", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"308", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"309", "Child Be…", false, []⟩,
  ⟨"31", "Swilly G…", false, []⟩,
  ⟨"310", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"311", "Route A2…", false, []⟩,
  ⟨"312", "Firemens…", true, ["- rev. 200…"]⟩,
  ⟨"313", "Industri…", false, []⟩,
  ⟨"314", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"315", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"316", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"317", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"318", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"319", "Control …", false, []⟩,
  ⟨"32", "Road Tra…", false, []⟩,
  ⟨"320", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"321", "Queen's …", false, []⟩,
  ⟨"322", "Back Str…", false, []⟩,
  ⟨"323", "Taxis (S…", true, ["- rev. 199…"]⟩,
  ⟨"324", "Fair Emp…", true, ["- rev. wit…"]⟩,
  ⟨"325", "Fair Emp…", true, ["- rev. wit…"]⟩,
  ⟨"326", "Family C…", false, ["Reg. 2 r…", "Reg. 7 r…"]⟩,
  ⟨"327", "Crown Co…", false, []⟩,
  ⟨"328", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Route U8…", false, []⟩,
  ⟨"33", "Road Rac…", true, []⟩,
  ⟨"330", "Rules of…", false, []⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"333", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["290", "291", "292", "293", "294", "295", "296", "297", "298", "3", "30", "300", "301", "302", "304", "305", "306", "307", "308", "309", "310", "312", "313", "314", "315", "316", "317", "318", "319", "32", "320", "323", "324", "325", "326", "327", "328", "330", "332", "333"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
