import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"317", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"319", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"320", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Royal Ul…", false, []⟩,
  ⟨"322", "Ulster S…", false, []⟩,
  ⟨"323", "Companie…", true, ["- spent."]⟩,
  ⟨"324", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"325", "Local", true, []⟩,
  ⟨"326", "African …", true, ["- rev. 200…"]⟩,
  ⟨"327", "Rate Reb…", false, ["Am.- 198…"]⟩,
  ⟨"328", "Local", true, []⟩,
  ⟨"329", "Traffic …", true, ["- spent"]⟩,
  ⟨"33", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"330", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"331", "Local", true, []⟩,
  ⟨"332", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"333", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"335", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Social S…", false, []⟩,
  ⟨"337", "One - Wa…", true, ["- rev. 199…"]⟩,
  ⟨"338", "Local Go…", false, []⟩,
  ⟨"339", "Notifica…", false, ["- rev. wit…"]⟩,
  ⟨"34", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"340", "Clean Ai…", false, ["Sch. 1 p…", "Sch. 1 r…"]⟩,
  ⟨"341", "Companie…", true, ["- spent"]⟩,
  ⟨"342", "Local", true, []⟩,
  ⟨"343", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"344", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"345", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"346", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"347", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Local", true, []⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

