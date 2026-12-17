import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Sea-Fish…", false, []⟩,
  ⟨"316", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"32", "Aerated …", false, []⟩,
  ⟨"320", "Local", true, []⟩,
  ⟨"321", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"322", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"323", "Blood Te…", false, []⟩,
  ⟨"324", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"325", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"326", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"327", "Coroners…", true, ["- rev. 199…"]⟩,
  ⟨"328", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"329", "Royal Ul…", false, []⟩,
  ⟨"33", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"330", "Ulster S…", false, []⟩,
  ⟨"331", "Medicine…", false, []⟩,
  ⟨"332", "Rate Reb…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"333", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"334", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"335", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"338", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"339", "Local", true, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"340", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"341", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"342", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"344", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"345", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"346", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"347", "Governme…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Local", true, []⟩,
  ⟨"349", "Cocoa an…", true, ["- rev. 200…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Legal Ai…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

