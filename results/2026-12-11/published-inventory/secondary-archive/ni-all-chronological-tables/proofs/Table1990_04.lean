import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"297", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"298", "Colleges…", false, []⟩,
  ⟨"299", "Route C2…", false, []⟩,
  ⟨"3", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Bovine O…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Tavanagh…", false, []⟩,
  ⟨"301", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"302", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"303", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"304", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Income R…", false, ["Reg. 4 r…"]⟩,
  ⟨"306", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"307", "Social S…", false, []⟩,
  ⟨"308", "Industri…", false, []⟩,
  ⟨"309", "Company …", false, []⟩,
  ⟨"31", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"310", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"311", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"312", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Travelli…", false, []⟩,
  ⟨"314", "Set- Asi…", false, []⟩,
  ⟨"315", "Northern…", false, []⟩,
  ⟨"316", "Level Cr…", false, []⟩,
  ⟨"317", "Belfast …", false, []⟩,
  ⟨"318", "M2 - T1 …", false, []⟩,
  ⟨"319", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"32", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"320", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"321", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"322", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"323", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Fleetwoo…", false, []⟩,
  ⟨"325", "Rossmare…", false, []⟩,
  ⟨"326", "Sydney S…", false, []⟩,
  ⟨"327", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"328", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Tryptoph…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Family C…", false, []⟩,
  ⟨"330", "One-Way …", false, []⟩,
  ⟨"331", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"332", "Birch Dr…", false, []⟩,
  ⟨"333", "Darragh …", false, []⟩,
  ⟨"334", "Personal…", false, []⟩,
  ⟨"335", "Prohibit…", false, []⟩,
  ⟨"336", "Rampart …", false, []⟩,
  ⟨"337", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Accounti…", true, ["- rev. SI …"]⟩,
  ⟨"339", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["297", "298", "3", "30", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32", "320", "321", "322", "323", "327", "328", "329", "33", "330", "331", "334", "335", "337", "338", "339"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
