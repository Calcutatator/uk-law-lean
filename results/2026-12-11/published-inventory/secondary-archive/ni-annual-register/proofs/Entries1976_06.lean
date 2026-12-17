import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"316", "Pigs (Fe…", false, []⟩,
  ⟨"317", "Patients…", true, ["- rev. 197…"]⟩,
  ⟨"318", "Motor Ca…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Local", true, []⟩,
  ⟨"32", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"320", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"322", "Sex Disc…", false, ["Reg. 4 a…"]⟩,
  ⟨"323", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"324", "Landing …", true, ["- rev. 198…"]⟩,
  ⟨"325", "Livestoc…", true, ["- rev. 198…"]⟩,
  ⟨"326", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"327", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"328", "Vitreous…", true, ["- rev. SI …"]⟩,
  ⟨"329", "Child Be…", false, ["Am. - 19…", "Reg. 2 r…"]⟩,
  ⟨"33", "Warble F…", false, ["Art. 5 r…"]⟩,
  ⟨"330", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"331", "Roads (T…", true, ["- expired"]⟩,
  ⟨"332", "Local", true, []⟩,
  ⟨"333", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"335", "Selectiv…", false, []⟩,
  ⟨"336", "Charges …", true, ["- rev. 198…"]⟩,
  ⟨"337", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"338", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"339", "Medicine…", false, []⟩,
  ⟨"34", "Housing …", false, ["Subst. -…"]⟩,
  ⟨"340", "Coroners…", false, []⟩,
  ⟨"341", "Poisons …", true, ["- spent"]⟩,
  ⟨"342", "Poisons …", true, ["- rev. 198…"]⟩,
  ⟨"343", "Legal Ad…", false, []⟩,
  ⟨"344", "Legal Ad…", false, []⟩,
  ⟨"345", "Legal Ai…", false, []⟩,
  ⟨"346", "Legal Ai…", false, []⟩,
  ⟨"347", "Legal Ad…", false, []⟩,
  ⟨"348", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"349", "Local", true, []⟩,
  ⟨"35", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"350", "Local", true, []⟩,
  ⟨"351", "Weights …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "315" "316" = .lt := by decide +kernel

