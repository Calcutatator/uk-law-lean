import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"281", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"282", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"283", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"284", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…"]⟩,
  ⟨"285", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"286", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…"]⟩,
  ⟨"287", "Personal…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Personal…", true, ["- rev. 201…"]⟩,
  ⟨"289", "Personal…", false, ["- rev. wit…"]⟩,
  ⟨"29", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Personal…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 s…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"291", "Personal…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"292", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"293", "Personal…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"294", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"295", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"296", "Protecte…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Road Rac…", true, []⟩,
  ⟨"298", "Home Pur…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Social S…", false, ["Art. 2 a…", "Sch. am.…"]⟩,
  ⟨"3", "Airfield…", false, []⟩,
  ⟨"30", "Statutor…", false, ["Appl. wi…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2 s…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9A …", "Reg. 11 …", "Reg. 12 …", "Reg. 16A…", "Reg. 17 …", "Reg. 20 …", "Reg. 21 …", "Reg. 21A…", "Reg. 21B…", "Reg. 23 …", "Reg. 25A…", "Reg. 26A…", "Reg. 28 …", "Reg. 32 …"]⟩,
  ⟨"300", "Chief Bu…", false, []⟩,
  ⟨"301", "Road Rac…", true, []⟩,
  ⟨"302", "Ashmount…", false, []⟩,
  ⟨"303", "Benburb …", false, []⟩,
  ⟨"304", "Rules of…", false, []⟩,
  ⟨"305", "Road Rac…", true, []⟩,
  ⟨"306", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Motor Ha…", false, ["Bye-Laws…"]⟩,
  ⟨"308", "Industri…", false, []⟩,
  ⟨"309", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"31", "Foyle Ar…", false, []⟩,
  ⟨"310", "Weights …", false, ["Reg. 5 a…", "Sch. 1 s…", "Sch. 3 a…", "Sch. 4 t…"]⟩,
  ⟨"311", "Suppleme…", false, []⟩,
  ⟨"312", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"313", "Road Rac…", true, []⟩,
  ⟨"314", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"315", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"316", "Road Rac…", true, []⟩,
  ⟨"317", "Calf Pre…", false, ["Regs. 2,…", "Sch. par…"]⟩,
  ⟨"318", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"319", "Sex Disc…", false, []⟩,
  ⟨"32", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Importat…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"322", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"323", "General …", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "298", "299", "30", "300", "304", "306", "307", "308", "309", "31", "310", "311", "312", "314", "315", "317", "318", "319", "32", "320", "321", "322", "323"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
