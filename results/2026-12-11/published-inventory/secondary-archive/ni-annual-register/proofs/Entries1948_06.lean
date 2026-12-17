import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "South Ar…", true, ["- spent"]⟩,
  ⟨"316", "Housing …", true, ["- expired"]⟩,
  ⟨"317", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"318", "Wages Co…", true, ["- spent"]⟩,
  ⟨"319", "Mental H…", true, ["- spent"]⟩,
  ⟨"32", "National…", true, ["- spent"]⟩,
  ⟨"320", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"321", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"322", "Mental H…", true, ["- spent"]⟩,
  ⟨"323", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"324", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"325", "Summons …", true, ["- spent"]⟩,
  ⟨"326", "Public H…", true, ["- spent"]⟩,
  ⟨"327", "Mental H…", true, ["- spent"]⟩,
  ⟨"328", "Bacon In…", true, ["- expired"]⟩,
  ⟨"329", "School H…", true, ["- spent"]⟩,
  ⟨"33", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"330", "Registra…", true, ["- spent"]⟩,
  ⟨"331", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"332", "Health S…", true, ["- spent"]⟩,
  ⟨"333", "Public H…", true, ["- spent"]⟩,
  ⟨"334", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"335", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"336", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"337", "Family A…", true, ["- spent"]⟩,
  ⟨"338", "Superann…", false, []⟩,
  ⟨"339", "Superann…", false, []⟩,
  ⟨"34", "Tillage …", true, ["- spent"]⟩,
  ⟨"340", "National…", true, ["- rev. 194…"]⟩,
  ⟨"341", "Electric…", false, []⟩,
  ⟨"342", "Electric…", true, ["- spent"]⟩,
  ⟨"343", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"344", "National…", true, ["- rev. 195…"]⟩,
  ⟨"345", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"346", "Baking W…", true, ["- spent"]⟩,
  ⟨"347", "Baking W…", true, ["- spent"]⟩,
  ⟨"348", "Baking W…", true, ["- spent"]⟩,
  ⟨"349", "Superann…", false, []⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"350", "National…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .expired, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .spent, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

