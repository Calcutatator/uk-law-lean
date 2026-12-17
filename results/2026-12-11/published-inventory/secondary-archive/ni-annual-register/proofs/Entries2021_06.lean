import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Health P…", false, []⟩,
  ⟨"316", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"317", "State Pe…", false, []⟩,
  ⟨"318", "State Pe…", false, []⟩,
  ⟨"319", "High Str…", false, []⟩,
  ⟨"32", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"320", "Pensions…", false, []⟩,
  ⟨"321", "Spring T…", false, []⟩,
  ⟨"322", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"323", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"324", "Parking …", false, ["Sch. 2 a…"]⟩,
  ⟨"325", "Withdraw…", true, []⟩,
  ⟨"326", "Tobacco …", false, []⟩,
  ⟨"327", "Traffic …", false, []⟩,
  ⟨"328", "Smoke-Fr…", false, []⟩,
  ⟨"329", "Health (…", false, []⟩,
  ⟨"33", "Taxi Dri…", false, []⟩,
  ⟨"330", "Nicotine…", false, []⟩,
  ⟨"331", "Tobacco …", false, []⟩,
  ⟨"332", "Smoke-fr…", false, []⟩,
  ⟨"333", "Parking …", false, []⟩,
  ⟨"334", "Health P…", false, []⟩,
  ⟨"335", "Edible C…", false, []⟩,
  ⟨"336", "Edible C…", false, []⟩,
  ⟨"337", "Regulati…", false, []⟩,
  ⟨"338", "Single U…", true, ["- rev. 202…"]⟩,
  ⟨"339", "Magistra…", false, []⟩,
  ⟨"34", "Schools …", false, []⟩,
  ⟨"340", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"341", "Withdraw…", true, []⟩,
  ⟨"342", "Misuse o…", true, ["- rev. 202…"]⟩,
  ⟨"343", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"344", "Taxis (2…", false, []⟩,
  ⟨"345", "Social S…", false, []⟩,
  ⟨"346", "Direct P…", false, []⟩,
  ⟨"347", "Statutor…", false, []⟩,
  ⟨"348", "Health P…", false, []⟩,
  ⟨"349", "Health P…", false, []⟩,
  ⟨"35", "Waiting …", false, []⟩,
  ⟨"36", "Parking …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

