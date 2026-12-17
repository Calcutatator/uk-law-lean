import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"297", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Calf Pre…", false, []⟩,
  ⟨"30", "Local Go…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Regs. 6,…", "Reg. 8 a…", "Regs. 9,…", "Reg. 11 …", "Regs. 15…", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 i…"]⟩,
  ⟨"300", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"301", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Weights …", false, []⟩,
  ⟨"303", "Housing …", false, []⟩,
  ⟨"304", "Housing …", false, []⟩,
  ⟨"305", "Royal Ul…", false, []⟩,
  ⟨"306", "Ulster S…", false, []⟩,
  ⟨"307", "Welfare …", false, []⟩,
  ⟨"308", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"309", "Welfare …", false, []⟩,
  ⟨"31", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"310", "Bankrupt…", false, ["Arrangem…", "Rule 38A…", "Rules 51…", "Rule 78 …", "Rules 93…", "Rule 158…", "Rules 16…", "Rule 210…", "Appendix…", "Forms 26…", "Form 130…"]⟩,
  ⟨"311", "Prohibit…", false, []⟩,
  ⟨"312", "Not prin…", true, []⟩,
  ⟨"313", "Voluntar…", true, ["- rev. 199…"]⟩,
  ⟨"314", "Companie…", false, []⟩,
  ⟨"315", "Judgment…", false, []⟩,
  ⟨"316", "Local", true, []⟩,
  ⟨"317", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"32", "General …", true, ["- rev. 198…"]⟩,
  ⟨"320", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Charges …", true, ["- rev. 198…"]⟩,
  ⟨"322", "Suppleme…", false, ["Reg. 4 r…", "Sch. 2 a…"]⟩,
  ⟨"323", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"324", "Local", true, []⟩,
  ⟨"325", "Local", true, []⟩,
  ⟨"326", "Explosiv…", false, []⟩,
  ⟨"327", "Magistra…", false, []⟩,
  ⟨"328", "Rates (P…", false, []⟩,
  ⟨"329", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"33", "General …", true, ["- rev. 198…"]⟩,
  ⟨"330", "Medicine…", true, ["- rev.1985…"]⟩,
  ⟨"331", "Bankrupt…", false, []⟩,
  ⟨"332", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"333", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Family I…", false, []⟩,
  ⟨"335", "Welfare …", false, []⟩,
  ⟨"336", "Marketin…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "313", "314", "315", "317", "318", "319", "32", "320", "321", "322", "323", "326", "327", "328", "329", "33", "331", "332", "333", "334", "335", "336"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
