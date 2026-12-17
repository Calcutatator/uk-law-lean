import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"296", "Building…", false, []⟩,
  ⟨"297", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Coffee a…", true, ["- rev. 200…"]⟩,
  ⟨"299", "Public U…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Remand (…", true, ["- spent"]⟩,
  ⟨"30", "Suppleme…", false, []⟩,
  ⟨"300", "Supreme …", false, []⟩,
  ⟨"301", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Pensions…", false, []⟩,
  ⟨"304", "Maintena…", true, ["- rev. 198…"]⟩,
  ⟨"305", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"306", "Statutor…", false, ["Reg. 1 a…", "Reg. 4A …", "Reg. 4 a…", "Reg. 8 s…", "Regs. 9,…"]⟩,
  ⟨"307", "Northern…", false, []⟩,
  ⟨"308", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"309", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"31", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"310", "One-Way …", false, ["Art. 4 a…", "Art. 5 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"311", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"313", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"315", "Sea-Fish…", false, []⟩,
  ⟨"316", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Aerated …", false, []⟩,
  ⟨"320", "Local", true, []⟩,
  ⟨"321", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"322", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"323", "Blood Te…", false, []⟩,
  ⟨"324", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"325", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"326", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"327", "Coroners…", true, ["- rev. 199…"]⟩,
  ⟨"328", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"329", "Royal Ul…", false, []⟩,
  ⟨"33", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"330", "Ulster S…", false, []⟩,
  ⟨"331", "Medicine…", false, []⟩,
  ⟨"332", "Rate Reb…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "332"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
