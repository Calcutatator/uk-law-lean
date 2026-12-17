import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Police C…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 5 …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Regs. 12…"]⟩,
  ⟨"317", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"318", "Increase…", false, []⟩,
  ⟨"319", "National…", true, ["- spent"]⟩,
  ⟨"32", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"320", "National…", true, ["- rev. 197…"]⟩,
  ⟨"321", "National…", true, ["- spent"]⟩,
  ⟨"322", "National…", true, ["- rev. 197…"]⟩,
  ⟨"323", "Health a…", false, []⟩,
  ⟨"324", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"325", "Historic…", false, []⟩,
  ⟨"326", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"327", "Housing …", false, []⟩,
  ⟨"328", "Housing …", false, []⟩,
  ⟨"329", "Housing …", false, []⟩,
  ⟨"33", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"330", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"331", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"332", "Health a…", false, []⟩,
  ⟨"333", "Local", true, []⟩,
  ⟨"334", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"335", "Local Go…", false, []⟩,
  ⟨"336", "Vehicles…", false, []⟩,
  ⟨"337", "Vehicles…", false, []⟩,
  ⟨"338", "Driving …", false, []⟩,
  ⟨"339", "Driving …", false, ["Contd. i…"]⟩,
  ⟨"34", "Northern…", false, []⟩,
  ⟨"340", "Local Go…", false, []⟩,
  ⟨"341", "Local Go…", false, []⟩,
  ⟨"342", "Rates (R…", true, ["- expired"]⟩,
  ⟨"343", "Local Go…", false, ["Am. - SI…", "Sch. rev…"]⟩,
  ⟨"344", "Water an…", true, ["- spent"]⟩,
  ⟨"345", "Health a…", false, []⟩,
  ⟨"346", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"347", "Educatio…", false, []⟩,
  ⟨"348", "County C…", false, ["- rev. 197…"]⟩,
  ⟨"349", "Magistra…", false, ["- rev. 197…"]⟩,
  ⟨"35", "Northern…", false, ["Am. - 19…"]⟩,
  ⟨"350", "Training…", false, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

