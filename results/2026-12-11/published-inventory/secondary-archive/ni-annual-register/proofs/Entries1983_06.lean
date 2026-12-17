import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"336", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"337", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"338", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"339", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"340", "Level Cr…", false, []⟩,
  ⟨"341", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"342", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"343", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"344", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Local", true, []⟩,
  ⟨"347", "Blood Te…", false, []⟩,
  ⟨"348", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Suppleme…", false, []⟩,
  ⟨"35", "Valuatio…", false, []⟩,
  ⟨"350", "Housing …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

