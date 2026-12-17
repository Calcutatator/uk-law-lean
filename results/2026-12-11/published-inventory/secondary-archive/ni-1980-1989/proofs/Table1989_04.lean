import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"293", "Magistra…", false, ["Sch. am.…"]⟩,
  ⟨"294", "Crown Co…", false, []⟩,
  ⟨"295", "Criminal…", false, []⟩,
  ⟨"296", "Crown Co…", false, []⟩,
  ⟨"297", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"298", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Consumer…", false, []⟩,
  ⟨"300", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"301", "Criminal…", false, []⟩,
  ⟨"302", "Magistra…", false, []⟩,
  ⟨"303", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Road Rac…", true, []⟩,
  ⟨"305", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"306", "County C…", false, []⟩,
  ⟨"307", "County C…", false, []⟩,
  ⟨"308", "Emulsifi…", true, ["- rev. 199…"]⟩,
  ⟨"309", "Agricult…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"31", "Price Ma…", false, []⟩,
  ⟨"310", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"311", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"312", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Motor Ve…", false, []⟩,
  ⟨"314", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"315", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Industri…", false, []⟩,
  ⟨"317", "Industri…", false, []⟩,
  ⟨"318", "Roads (T…", true, []⟩,
  ⟨"319", "Social S…", false, []⟩,
  ⟨"32", "Vehicle …", false, []⟩,
  ⟨"320", "Docks Re…", true, ["- rev. 201…"]⟩,
  ⟨"321", "Loading …", false, ["Reg. 2 a…", "Reg. 5 r…", "Regs. 7,…"]⟩,
  ⟨"322", "Matrimon…", false, []⟩,
  ⟨"323", "Domestic…", false, []⟩,
  ⟨"324", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Caledon …", false, []⟩,
  ⟨"326", "Income S…", false, ["Reg. 3 r…"]⟩,
  ⟨"327", "Home Pur…", false, []⟩,
  ⟨"328", "Criminal…", false, []⟩,
  ⟨"329", "Criminal…", false, []⟩,
  ⟨"33", "Gas Cyli…", false, []⟩,
  ⟨"330", "Family L…", false, []⟩
]
private def catalogueNumbers : List String := ["293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316", "317", "319", "32", "320", "321", "322", "323", "324", "326", "327", "328", "329", "33", "330"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
