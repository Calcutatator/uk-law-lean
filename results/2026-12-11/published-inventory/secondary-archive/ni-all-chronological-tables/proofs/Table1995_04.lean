import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"286", "Health a…", false, ["Reg. 5 r…"]⟩,
  ⟨"287", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"288", "Temporar…", true, []⟩,
  ⟨"289", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Register…", false, []⟩,
  ⟨"290", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"291", "Insolven…", false, []⟩,
  ⟨"292", "One-Way …", false, []⟩,
  ⟨"293", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"294", "Airports…", false, []⟩,
  ⟨"295", "Ballybri…", false, []⟩,
  ⟨"296", "Mines an…", true, ["- rev. 201…"]⟩,
  ⟨"297", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"298", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Secure T…", false, []⟩,
  ⟨"3", "Gas Safe…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Lagansid…", false, []⟩,
  ⟨"300", "Road Rac…", true, []⟩,
  ⟨"301", "Social S…", false, ["Sch. 2 r…", "Sch. 4 a…"]⟩,
  ⟨"302", "Traffic …", false, []⟩,
  ⟨"303", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Arts Cou…", false, []⟩,
  ⟨"305", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"306", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"307", "One- Way…", false, []⟩,
  ⟨"308", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"309", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"31", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"310", "Route A4…", false, []⟩,
  ⟨"311", "Control …", false, ["Art. 1A …"]⟩,
  ⟨"312", "Companie…", false, ["Sch. am.…"]⟩,
  ⟨"313", "Companie…", false, []⟩,
  ⟨"314", "Owenbeg …", false, []⟩,
  ⟨"315", "Landing …", false, []⟩,
  ⟨"316", "One-Way …", false, []⟩,
  ⟨"317", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Sex Disc…", false, []⟩,
  ⟨"319", "One-Way …", false, []⟩,
  ⟨"32", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Fair Hil…", false, []⟩,
  ⟨"321", "The Mead…", false, []⟩,
  ⟨"322", "Wildlife…", false, []⟩,
  ⟨"323", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"324", "Water (T…", false, []⟩,
  ⟨"325", "Change o…", false, []⟩,
  ⟨"326", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"327", "Control …", false, ["Art. 3 a…"]⟩,
  ⟨"328", "Urban Cl…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "296", "297", "299", "3", "30", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "311", "312", "313", "315", "316", "317", "318", "319", "32", "322", "323", "325", "326", "327", "328"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
