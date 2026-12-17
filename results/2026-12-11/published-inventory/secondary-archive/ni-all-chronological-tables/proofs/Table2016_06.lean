import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"320", "Rann Roa…", false, []⟩,
  ⟨"321", "Wandswor…", false, []⟩,
  ⟨"322", "B122 Mur…", false, []⟩,
  ⟨"323", "Old Road…", false, []⟩,
  ⟨"324", "Fortwill…", false, []⟩,
  ⟨"325", "Welform …", false, []⟩,
  ⟨"326", "Housing …", false, ["Reg. 1 a…"]⟩,
  ⟨"327", "Special …", false, []⟩,
  ⟨"328", "Food Hyg…", false, []⟩,
  ⟨"329", "Local Go…", false, []⟩,
  ⟨"33", "Proceeds…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Sch. ins…"]⟩,
  ⟨"330", "Pensions…", false, []⟩,
  ⟨"331", "Rates (A…", false, []⟩,
  ⟨"332", "Environm…", false, []⟩,
  ⟨"333", "Domestic…", false, []⟩,
  ⟨"334", "General …", false, []⟩,
  ⟨"335", "Optical …", false, []⟩,
  ⟨"336", "Civil Le…", false, []⟩,
  ⟨"337", "Civil Le…", false, []⟩,
  ⟨"338", "Civil Le…", false, []⟩,
  ⟨"339", "Superann…", false, []⟩,
  ⟨"34", "Public S…", false, []⟩,
  ⟨"340", "Public S…", false, []⟩,
  ⟨"341", "Parking …", false, []⟩,
  ⟨"342", "Loading …", false, []⟩,
  ⟨"343", "Passenge…", false, []⟩,
  ⟨"344", "Public S…", false, []⟩,
  ⟨"345", "Food Hyg…", false, []⟩,
  ⟨"346", "Carlingf…", false, []⟩,
  ⟨"347", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"349", "Roads (S…", false, []⟩,
  ⟨"35", "Salaries…", false, []⟩,
  ⟨"350", "Motor Ha…", true, ["- rev. SI …"]⟩,
  ⟨"351", "Parking …", false, ["Sch. 2 s…"]⟩,
  ⟨"352", "Parking …", false, []⟩,
  ⟨"353", "Pensions…", false, []⟩,
  ⟨"354", "Student …", false, []⟩,
  ⟨"355", "Health a…", false, []⟩,
  ⟨"356", "Parking …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["320", "321", "322", "323", "324", "325", "326", "327", "328", "329", "33", "330", "331", "332", "333", "334", "335", "336", "337", "338", "339", "34", "340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "352", "353", "354", "355", "356"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
