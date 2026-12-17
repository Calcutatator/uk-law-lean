import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"282", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"283", "County C…", true, ["- rev.1989…"]⟩,
  ⟨"284", "Mountpot…", false, []⟩,
  ⟨"285", "Florence…", false, []⟩,
  ⟨"286", "River Ba…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Diseases…", false, []⟩,
  ⟨"288", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"289", "Prohibit…", false, []⟩,
  ⟨"29", "Vaughan'…", false, []⟩,
  ⟨"290", "Industri…", false, []⟩,
  ⟨"291", "Roads (T…", true, []⟩,
  ⟨"292", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"293", "Judicial…", false, []⟩,
  ⟨"294", "Judicial…", false, ["Art. 4 a…", "Art. 7 a…", "Art. 9 a…", "Art. 10 …", "Art. 11 …", "Art. 12 …", "Art. 13 …"]⟩,
  ⟨"295", "Judicial…", false, []⟩,
  ⟨"296", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Communit…", true, ["- rev. 200…"]⟩,
  ⟨"298", "Social S…", false, []⟩,
  ⟨"299", "Teachers…", false, []⟩,
  ⟨"3", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Ulster S…", false, []⟩,
  ⟨"300", "Licensin…", false, []⟩,
  ⟨"301", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"302", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Family C…", false, ["Regs. 2,…", "Reg. 7 r…", "Reg. 9 a…"]⟩,
  ⟨"304", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Blood Te…", false, []⟩,
  ⟨"306", "Roads (T…", false, []⟩,
  ⟨"307", "Trunk Ro…", false, []⟩,
  ⟨"308", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"309", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"31", "Ulster S…", false, []⟩,
  ⟨"310", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"311", "One-Way …", false, []⟩,
  ⟨"312", "Social S…", false, []⟩,
  ⟨"313", "Pesticid…", true, ["- rev. 199…"]⟩,
  ⟨"314", "Housing …", false, ["Regs. 5,…"]⟩,
  ⟨"315", "Road Rac…", true, []⟩,
  ⟨"316", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"317", "Cereal S…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Income S…", false, ["Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Sch. 1 r…"]⟩,
  ⟨"319", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Social S…", false, []⟩,
  ⟨"321", "Farm Bus…", false, ["Art. 5 s…", "Art. 6 a…", "Sch. am.…"]⟩,
  ⟨"322", "Roads (S…", false, ["Sch. 1 a…", "Sch. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["282", "283", "286", "287", "288", "289", "29", "290", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "308", "309", "31", "310", "311", "312", "313", "314", "316", "317", "318", "319", "32", "320", "321", "322"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
