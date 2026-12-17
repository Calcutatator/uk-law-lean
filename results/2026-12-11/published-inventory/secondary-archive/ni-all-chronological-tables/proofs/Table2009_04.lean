import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"299", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"3", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"30", "Potatoes…", false, []⟩,
  ⟨"300", "Barbour …", false, []⟩,
  ⟨"301", "T6 Land …", false, []⟩,
  ⟨"302", "Motor Ve…", true, ["- rev. 202…"]⟩,
  ⟨"303", "Rehabili…", false, []⟩,
  ⟨"304", "Safeguar…", false, ["Art. 2 a…", "Art. 10 …", "Arts. 5 …", "Arts. 24…"]⟩,
  ⟨"305", "Safeguar…", false, ["Art. 3 r…", "Art. 4 r…", "Art. 4 a…", "Art. 5 r…", "Art. 7 r…"]⟩,
  ⟨"306", "Safeguar…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"307", "One-Way …", false, []⟩,
  ⟨"308", "Cycle Ro…", false, []⟩,
  ⟨"309", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"31", "Rates (R…", false, []⟩,
  ⟨"310", "Magistra…", false, []⟩,
  ⟨"311", "Magistra…", false, []⟩,
  ⟨"312", "Access t…", false, []⟩,
  ⟨"313", "Magistra…", false, ["Rules am…", "Rule 2 a…", "Rule 2 r…", "Rule 5 a…", "Rule 6 a…", "Rule 8 a…", "Rules 9,…", "Rules 10…", "Rule 12 …", "Rule 13 …", "Rule 16 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"314", "Legal Ai…", false, []⟩,
  ⟨"315", "European…", false, []⟩,
  ⟨"316", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"317", "Work and…", false, []⟩,
  ⟨"318", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"319", "Roads (S…", false, ["Sch. 2 a…"]⟩,
  ⟨"32", "Local Go…", false, ["Regs. ap…", "Regs. re…", "Regs. co…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Regs. 8 …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 39 …", "Reg. 40 …", "Sch. 1 i…"]⟩,
  ⟨"320", "Pharmace…", false, []⟩,
  ⟨"321", "Agricult…", true, ["- rev. 201…"]⟩,
  ⟨"322", "Taxis (C…", false, []⟩,
  ⟨"323", "Products…", false, []⟩,
  ⟨"324", "Charitie…", false, []⟩,
  ⟨"325", "Register…", false, []⟩,
  ⟨"326", "Zoonoses…", true, ["- rev. 201…"]⟩,
  ⟨"327", "Social S…", false, []⟩,
  ⟨"328", "Housing …", true, ["- rev. 201…"]⟩,
  ⟨"329", "Travelli…", false, []⟩,
  ⟨"33", "Local Go…", false, ["Regs. re…", "Regs. co…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 i…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Regs. 20…", "Reg. 20A…", "Reg. 20B…", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 33A…", "Reg. 34 …", "Reg. 35 …", "Reg. 41 …", "Reg. 42 …", "Reg. 45A…", "Reg. 45B…", "Reg. 45C…", "Reg. 47A…", "Reg. 54 …", "Reg. 59 …", "Reg. 64A…", "Reg. 70 …", "Reg. 71A…", "Reg. 72 …", "Reg. 76 …", "Reg. 81 …", "Reg. 92 …", "Regs. 77…", "Reg. 79 …", "Reg. 91 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 i…", "Pt. 10 a…"]⟩,
  ⟨"330", "Rathgael…", false, []⟩,
  ⟨"331", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"332", "Medicine…", false, []⟩,
  ⟨"333", "Medicine…", false, []⟩,
  ⟨"334", "Medicine…", false, []⟩,
  ⟨"335", "Salaries…", true, ["- rev. 201…"]⟩,
  ⟨"336", "Motor Ve…", false, []⟩,
  ⟨"337", "Police a…", false, []⟩,
  ⟨"338", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"339", "Rate Rel…", false, []⟩,
  ⟨"34", "Local Go…", false, ["rev. wit…"]⟩,
  ⟨"340", "Plant He…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["30", "300", "301", "302", "303", "304", "305", "306", "308", "31", "310", "311", "312", "313", "314", "315", "316", "317", "318", "32", "320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "335", "336", "337", "338", "339", "34", "340"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
