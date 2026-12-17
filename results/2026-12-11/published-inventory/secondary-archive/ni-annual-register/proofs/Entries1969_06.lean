import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Local", true, []⟩,
  ⟨"316", "National…", true, ["- rev. 198…"]⟩,
  ⟨"317", "National…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Ionising…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Commissi…", false, []⟩,
  ⟨"32", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Increase…", false, []⟩,
  ⟨"321", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"322", "Roads (T…", true, ["- expired"]⟩,
  ⟨"323", "Local", true, []⟩,
  ⟨"324", "Northern…", true, ["- expired"]⟩,
  ⟨"325", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"326", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"327", "Age of M…", false, []⟩,
  ⟨"328", "Births a…", false, []⟩,
  ⟨"329", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"33", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"330", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"331", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"332", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"333", "Road Tra…", false, []⟩,
  ⟨"334", "Exotic A…", true, ["- rev. 197…"]⟩,
  ⟨"335", "Local", true, []⟩,
  ⟨"336", "Health S…", true, ["- spent"]⟩,
  ⟨"337", "Asbestos…", true, ["- rev. 198…"]⟩,
  ⟨"338", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"339", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"34", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Pigs Mar…", false, []⟩,
  ⟨"341", "Housing …", true, ["- spent"]⟩,
  ⟨"342", "Legal Ai…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "County C…", false, ["Am.- 197…"]⟩,
  ⟨"346", "Artifici…", true, ["- rev. 198…"]⟩,
  ⟨"347", "Soft Dri…", true, ["- rev. 197…"]⟩,
  ⟨"348", "Commissi…", false, []⟩,
  ⟨"349", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Road Veh…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .local, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

