import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"29", "Roads (S…", false, []⟩,
  ⟨"290", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"291", "Temporar…", true, []⟩,
  ⟨"292", "Housing …", false, []⟩,
  ⟨"293", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"294", "Temporay…", true, []⟩,
  ⟨"295", "Road Rac…", true, []⟩,
  ⟨"296", "Route B5…", false, []⟩,
  ⟨"297", "Temporar…", true, []⟩,
  ⟨"298", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Electric…", false, []⟩,
  ⟨"3", "Extingui…", false, []⟩,
  ⟨"30", "Roads (S…", false, []⟩,
  ⟨"300", "Carn Ind…", false, []⟩,
  ⟨"301", "Lower Qu…", false, []⟩,
  ⟨"302", "Industri…", false, []⟩,
  ⟨"303", "Products…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Products…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Animals …", true, ["- rev. 199…"]⟩,
  ⟨"306", "Fish Hea…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Animals …", false, ["Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"308", "Educatio…", false, []⟩,
  ⟨"309", "Churchil…", false, []⟩,
  ⟨"31", "Aflatoxi…", true, ["- rev. 199…"]⟩,
  ⟨"310", "Departme…", false, []⟩,
  ⟨"311", "Income S…", false, ["Regs. 3,…"]⟩,
  ⟨"312", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Nurses, …", false, ["Rule 2 r…", "Rule 7 a…", "Rule 12 …", "Rule 22 …", "Rule 29 …", "Rule 31 …", "Rule 32 …", "Rule 33 …", "Rule 34 …", "Rule 49 …", "Sch. 2 a…"]⟩,
  ⟨"314", "Temporar…", true, []⟩,
  ⟨"315", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"317", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"318", "Teachers…", false, ["Reg. 3 a…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 6 a…"]⟩,
  ⟨"319", "Fire Ser…", false, []⟩,
  ⟨"32", "Canal Qu…", false, []⟩,
  ⟨"320", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Temporar…", true, []⟩,
  ⟨"322", "County C…", false, []⟩,
  ⟨"323", "Offshore…", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 7 a…"]⟩,
  ⟨"324", "Occupati…", false, []⟩,
  ⟨"325", "Pneumoco…", false, []⟩,
  ⟨"326", "Health a…", false, ["Pt. 2 am…", "Pt. 3 re…", "Pt. 5A i…", "Pt. 7 am…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 5A …", "Regs. 5A…", "Regs. 5B…", "Regs. 5F…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 25 …", "Regs. 25…", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 32 …", "Regs. 34…", "Reg. 36 …", "Reg. 37 …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 10 …", "Sch. 11 …"]⟩,
  ⟨"327", "Royal Ul…", false, []⟩,
  ⟨"328", "Upper Dr…", false, []⟩,
  ⟨"329", "Egg Prod…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Judicial…", false, []⟩,
  ⟨"330", "Extracti…", true, ["- rev. 201…"]⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Judgment…", false, []⟩,
  ⟨"335", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Temporar…", true, []⟩,
  ⟨"337", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"338", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["29", "290", "292", "293", "298", "299", "30", "302", "303", "304", "305", "306", "307", "308", "31", "310", "311", "312", "313", "315", "316", "317", "318", "319", "320", "322", "323", "324", "325", "326", "327", "329", "33", "330", "332", "333", "334", "335", "337", "338"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
