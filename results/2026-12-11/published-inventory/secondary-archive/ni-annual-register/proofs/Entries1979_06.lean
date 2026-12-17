import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "College …", true, ["- rev. 198…"]⟩,
  ⟨"316", "Local", true, []⟩,
  ⟨"317", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Belfast …", false, ["Sch. 1 s…"]⟩,
  ⟨"320", "Motor Ca…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Road Tra…", false, []⟩,
  ⟨"323", "Unsolici…", false, []⟩,
  ⟨"324", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Companie…", true, ["- spent"]⟩,
  ⟨"326", "Transpla…", true, ["- rev. 198…"]⟩,
  ⟨"327", "Building…", true, ["- spent"]⟩,
  ⟨"328", "Local", true, []⟩,
  ⟨"329", "Local", true, []⟩,
  ⟨"33", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"330", "Weight R…", true, ["- rev. 198…"]⟩,
  ⟨"331", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"332", "Lough Er…", false, []⟩,
  ⟨"333", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"334", "Gas Cyli…", true, ["- rev. 199…"]⟩,
  ⟨"335", "Register…", false, []⟩,
  ⟨"336", "Local", true, []⟩,
  ⟨"337", "Local", true, []⟩,
  ⟨"338", "Pensions…", false, []⟩,
  ⟨"339", "Pensions…", false, []⟩,
  ⟨"34", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Local", true, []⟩,
  ⟨"341", "Prohibit…", false, []⟩,
  ⟨"342", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"343", "Prohibit…", false, []⟩,
  ⟨"344", "Prohibit…", false, []⟩,
  ⟨"345", "Prohibit…", false, []⟩,
  ⟨"346", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"347", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Prohibit…", false, []⟩,
  ⟨"349", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"35", "Ready-ma…", true, ["- rev. 198…"]⟩,
  ⟨"350", "Prohibit…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

