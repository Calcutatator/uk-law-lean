import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"301", "Foyle Ar…", false, []⟩,
  ⟨"302", "Foyle Ar…", false, []⟩,
  ⟨"303", "Pension …", false, []⟩,
  ⟨"304", "Inshore …", false, []⟩,
  ⟨"305", "Pensions…", false, []⟩,
  ⟨"306", "Children…", false, []⟩,
  ⟨"307", "Smoke-fr…", false, []⟩,
  ⟨"308", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"309", "Parking …", false, ["Art. 1 a…", "Art. 4 s…", "Art. 5 a…", "Sch. sub…"]⟩,
  ⟨"31", "Roads (S…", false, []⟩,
  ⟨"310", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"311", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"312", "Loading …", false, []⟩,
  ⟨"313", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"314", "Police T…", false, []⟩,
  ⟨"315", "Cross Bo…", false, ["Reg. 2 a…", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …"]⟩,
  ⟨"316", "Prohibit…", false, []⟩,
  ⟨"317", "Cycle Ro…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"318", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"319", "Fisherie…", false, []⟩,
  ⟨"32", "Coroners…", false, []⟩,
  ⟨"320", "Traffic …", false, []⟩,
  ⟨"321", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"322", "Waiting …", false, []⟩,
  ⟨"323", "Milk and…", true, ["- rev. SI …"]⟩,
  ⟨"324", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"325", "Police (…", false, ["Reg. 5 r…"]⟩,
  ⟨"326", "Fixed-Te…", true, ["- rev. 200…"]⟩,
  ⟨"327", "Roads (S…", false, []⟩,
  ⟨"328", "Westlink…", false, ["Art. 3 a…", "Sch. sub…"]⟩,
  ⟨"329", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"33", "Foyle Ar…", false, []⟩,
  ⟨"330", "Cycle Tr…", false, []⟩,
  ⟨"331", "Child Ma…", false, []⟩,
  ⟨"332", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"333", "Public H…", false, ["Regs. 8,…"]⟩,
  ⟨"334", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"335", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"336", "Specifie…", false, ["Sch. 1 a…"]⟩,
  ⟨"337", "Waiting …", false, []⟩,
  ⟨"338", "Parking …", false, []⟩,
  ⟨"339", "Welfare …", false, []⟩,
  ⟨"34", "Less Fav…", false, ["Regs. 5,…", "Regs. 9 …", "Sch. 2 s…"]⟩,
  ⟨"340", "Zoonoses…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 5 a…"]⟩,
  ⟨"341", "Road Tra…", false, []⟩,
  ⟨"342", "Welfare …", false, []⟩,
  ⟨"343", "Social S…", false, []⟩,
  ⟨"344", "Motor Ve…", false, []⟩,
  ⟨"345", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"346", "Establis…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"347", "Ballywoo…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Benvardi…", true, ["- rev. 201…"]⟩,
  ⟨"349", "T7 (Broa…", false, []⟩,
  ⟨"35", "Magistra…", false, []⟩,
  ⟨"350", "Health a…", false, []⟩,
  ⟨"351", "Mesothel…", false, []⟩,
  ⟨"352", "Pneumoco…", false, []⟩,
  ⟨"353", "Mesothel…", false, ["Reg. 4 a…", "Regs. 4A…", "Reg. 6 a…"]⟩,
  ⟨"354", "Mesothel…", false, ["Sch. am.…", "Sch. sub…"]⟩,
  ⟨"355", "Social S…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Sch. 1 a…"]⟩,
  ⟨"356", "Statutor…", false, []⟩,
  ⟨"357", "Social F…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["301", "302", "303", "304", "305", "306", "307", "310", "314", "315", "317", "318", "319", "32", "323", "324", "325", "326", "328", "33", "331", "333", "336", "339", "34", "340", "341", "342", "343", "344", "346", "35", "350", "351", "352", "353", "354", "355", "356", "357"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
