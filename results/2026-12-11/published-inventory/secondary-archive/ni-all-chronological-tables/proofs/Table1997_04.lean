import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"272", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"273", "Race Rel…", false, []⟩,
  ⟨"274", "Route B6…", false, []⟩,
  ⟨"275", "Divorce …", true, ["- rev. 200…"]⟩,
  ⟨"276", "Bridge S…", false, []⟩,
  ⟨"277", "Licensin…", false, []⟩,
  ⟨"278", "Magistra…", false, ["Rule 2 a…", "Rule 4 a…", "Rules 6,…", "Sch. am.…"]⟩,
  ⟨"279", "Road Tra…", false, []⟩,
  ⟨"28", "Registra…", false, ["Regs. 2,…", "Sch. am.…", "Sch. For…"]⟩,
  ⟨"280", "Road Tra…", false, []⟩,
  ⟨"281", "Route C4…", false, []⟩,
  ⟨"282", "Road Rac…", true, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"285", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"286", "Protecti…", false, []⟩,
  ⟨"287", "Medicine…", false, []⟩,
  ⟨"288", "Medicine…", false, []⟩,
  ⟨"289", "On-Stree…", false, []⟩,
  ⟨"29", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"290", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"291", "Route U3…", false, []⟩,
  ⟨"292", "Rosewood…", false, []⟩,
  ⟨"293", "Clanconn…", false, []⟩,
  ⟨"294", "Route U3…", false, []⟩,
  ⟨"295", "Court Fu…", false, []⟩,
  ⟨"296", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"298", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"3", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"30", "Route C2…", false, []⟩,
  ⟨"300", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"301", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"302", "Road Rac…", true, []⟩,
  ⟨"303", "Road Rac…", true, []⟩,
  ⟨"304", "Road Rac…", true, []⟩,
  ⟨"305", "Road Veh…", true, ["- rev. 200…"]⟩,
  ⟨"306", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Educatio…", false, []⟩,
  ⟨"308", "Public S…", false, []⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Road Rac…", true, []⟩,
  ⟨"312", "Teachers…", false, ["Reg. 3 a…", "Reg. 6 r…"]⟩,
  ⟨"313", "Companie…", false, []⟩,
  ⟨"314", "Companie…", false, []⟩,
  ⟨"315", "Special …", false, ["- rev. wit…"]⟩,
  ⟨"316", "Social S…", false, []⟩,
  ⟨"317", "Old Dund…", false, []⟩,
  ⟨"318", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Bovine P…", true, ["- rev. 199…"]⟩,
  ⟨"32", "Proceeds…", false, []⟩,
  ⟨"320", "Race Rel…", false, ["Art. 1 a…", "Arts. 4,…"]⟩,
  ⟨"321", "Race Rel…", false, []⟩,
  ⟨"322", "Race Rel…", false, ["Reg. 4 a…"]⟩,
  ⟨"323", "Medicine…", false, []⟩,
  ⟨"324", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"325", "Foyle Ar…", false, []⟩,
  ⟨"326", "Game Bir…", false, []⟩,
  ⟨"327", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"328", "Property…", false, []⟩,
  ⟨"329", "Road Rac…", true, []⟩,
  ⟨"33", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…"]⟩
]
private def catalogueNumbers : List String := ["272", "273", "275", "277", "278", "279", "28", "280", "286", "29", "295", "296", "297", "298", "299", "3", "300", "301", "305", "306", "307", "308", "31", "312", "313", "314", "315", "316", "319", "32", "320", "321", "322", "324", "325", "326", "327", "328", "33", "330"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
