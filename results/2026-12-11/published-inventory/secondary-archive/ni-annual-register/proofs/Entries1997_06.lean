import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Special …", false, ["- rev. wit…"]⟩,
  ⟨"316", "Social S…", false, []⟩,
  ⟨"317", "Old Dund…", false, []⟩,
  ⟨"318", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Bovine P…", true, ["- rev. 199…"]⟩,
  ⟨"32", "Proceeds…", false, []⟩,
  ⟨"320", "Race Rel…", false, ["Art. 1 a…", "Arts. 4,…"]⟩,
  ⟨"321", "Race Rel…", false, []⟩,
  ⟨"322", "Race Rel…", false, ["Reg. 4 a…"]⟩,
  ⟨"323", "Medicine…", false, []⟩,
  ⟨"324", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"325", "Foyle Ar…", false, []⟩,
  ⟨"326", "Game Bir…", false, []⟩,
  ⟨"327", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"328", "Property…", false, []⟩,
  ⟨"329", "Road Rac…", true, []⟩,
  ⟨"33", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"330", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"331", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"332", "Prohibit…", false, []⟩,
  ⟨"333", "Registra…", true, ["- rev. 202…"]⟩,
  ⟨"334", "Restrict…", true, ["- rev. 200…"]⟩,
  ⟨"335", "Traffic …", false, []⟩,
  ⟨"336", "Road Tra…", false, []⟩,
  ⟨"337", "Route B2…", false, []⟩,
  ⟨"338", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"339", "Social S…", false, ["Mod. - 2…"]⟩,
  ⟨"34", "One-Way …", false, []⟩,
  ⟨"340", "Miscella…", true, ["- rev. 201…"]⟩,
  ⟨"341", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"342", "Legal Ad…", false, []⟩,
  ⟨"343", "Legal Ai…", false, []⟩,
  ⟨"344", "Road Tra…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Welfare …", false, []⟩,
  ⟨"346", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"347", "Roads (S…", false, []⟩,
  ⟨"348", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"349", "Industri…", false, []⟩,
  ⟨"35", "Artifici…", false, []⟩,
  ⟨"350", "Educatio…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

