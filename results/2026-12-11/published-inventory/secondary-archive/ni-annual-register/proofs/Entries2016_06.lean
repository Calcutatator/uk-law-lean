import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Hybrid S…", false, []⟩,
  ⟨"316", "Employer…", false, []⟩,
  ⟨"317", "Justice …", false, []⟩,
  ⟨"318", "Gilpinst…", false, []⟩,
  ⟨"319", "Road Rac…", true, []⟩,
  ⟨"32", "Pension …", true, ["- rev. 201…"]⟩,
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
  ⟨"350", "Motor Ha…", true, ["- rev. SI …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

