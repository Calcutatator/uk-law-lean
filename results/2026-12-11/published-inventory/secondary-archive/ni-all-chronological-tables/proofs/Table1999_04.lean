import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"289", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"29", "High Str…", false, []⟩,
  ⟨"290", "Road Rac…", true, []⟩,
  ⟨"291", "Road Rac…", true, []⟩,
  ⟨"292", "Road Rac…", true, []⟩,
  ⟨"293", "Health a…", false, []⟩,
  ⟨"294", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17A…", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Sch. Pt.…", "Sch. am.…", "Sch. rev…", "Sch. 1 r…", "Sch. 2 i…", "Sch. 2 a…"]⟩,
  ⟨"295", "Communit…", true, ["- rev. 200…"]⟩,
  ⟨"296", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"297", "Motorway…", false, []⟩,
  ⟨"298", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"299", "Food (An…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"30", "Corporat…", false, []⟩,
  ⟨"300", "Food (Pe…", true, ["- rev. 200…"]⟩,
  ⟨"301", "Natural …", true, ["- rev. 200…"]⟩,
  ⟨"302", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"304", "Lifting …", false, ["Reg. 2 a…", "Reg. 9 r…", "Reg. 9 a…", "Reg. 11 …", "Regs, 13…", "Sch. 3 r…"]⟩,
  ⟨"305", "Provisio…", false, ["Reg. 4 a…", "Reg. 6 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 18 …", "Reg. 35 …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 5 r…"]⟩,
  ⟨"306", "Race Rel…", false, []⟩,
  ⟨"307", "Animal F…", false, ["- rev. 199…"]⟩,
  ⟨"308", "Bovines …", true, ["- rev. 200…"]⟩,
  ⟨"309", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"31", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Social S…", false, ["Art. 4 a…", "Art. 9 r…", "Arts. 10…"]⟩,
  ⟨"311", "Sex Disc…", false, ["Reg. 5 r…"]⟩,
  ⟨"312", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"313", "Road Rac…", true, []⟩,
  ⟨"314", "Industri…", false, []⟩,
  ⟨"315", "Income S…", false, []⟩,
  ⟨"316", "Road Rac…", true, []⟩,
  ⟨"317", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"318", "Road Rac…", true, []⟩,
  ⟨"319", "Road Rac…", true, []⟩,
  ⟨"32", "Scheme f…", false, ["Reg. 3 a…", "Sch. am.…"]⟩,
  ⟨"320", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"322", "Bovine S…", true, ["- rev. 200…"]⟩,
  ⟨"323", "Bovine S…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Cattle P…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 10 …", "Reg. 13 …"]⟩,
  ⟨"325", "Waste an…", false, []⟩,
  ⟨"326", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"327", "Disabili…", false, []⟩,
  ⟨"328", "Game Bir…", false, []⟩,
  ⟨"329", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"33", "Construc…", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"330", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"331", "Electric…", false, []⟩,
  ⟨"332", "Control …", false, []⟩,
  ⟨"333", "Rules of…", false, []⟩,
  ⟨"334", "County C…", false, []⟩,
  ⟨"335", "Food (An…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["289", "293", "294", "295", "296", "297", "298", "299", "3", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "314", "315", "317", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "33", "331", "333", "334", "335"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
