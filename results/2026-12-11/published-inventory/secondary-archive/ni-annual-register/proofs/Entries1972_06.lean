import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Nurses R…", false, []⟩,
  ⟨"316", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"319", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"320", "National…", true, ["- rev. 197…"]⟩,
  ⟨"321", "Family A…", true, ["- rev. 198…"]⟩,
  ⟨"322", "National…", true, ["- rev. 199…"]⟩,
  ⟨"323", "Petty Se…", false, []⟩,
  ⟨"324", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"325", "Local", true, []⟩,
  ⟨"326", "Local", true, []⟩,
  ⟨"327", "Housing …", false, []⟩,
  ⟨"328", "Housing …", false, []⟩,
  ⟨"329", "Legal Ai…", false, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"330", "Legal Ad…", false, []⟩,
  ⟨"331", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"332", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"333", "County C…", false, []⟩,
  ⟨"334", "Ulster S…", false, []⟩,
  ⟨"335", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"336", "Royal Ul…", false, []⟩,
  ⟨"337", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"338", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"339", "Welfare …", false, []⟩,
  ⟨"34", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"340", "Legal Ai…", false, []⟩,
  ⟨"341", "Dundrum …", true, ["- rev. 198…"]⟩,
  ⟨"342", "Civil Ev…", false, []⟩,
  ⟨"343", "Health S…", false, ["Reg. 27 …"]⟩,
  ⟨"344", "European…", false, []⟩,
  ⟨"345", "Housing …", false, []⟩,
  ⟨"346", "Housing …", false, []⟩,
  ⟨"347", "Ulster S…", false, []⟩,
  ⟨"348", "Royal Ul…", false, []⟩,
  ⟨"349", "Electora…", false, ["Am.- 198…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"350", "Schedule…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

