import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Road Rac…", true, []⟩,
  ⟨"316", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"317", "Social S…", false, ["Reg. 2A …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8A …", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 12 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Pt. II A…", "Sch. 2 r…"]⟩,
  ⟨"318", "Route B8…", false, []⟩,
  ⟨"319", "King Str…", false, []⟩,
  ⟨"32", "Road Tra…", true, ["- rev. SI …"]⟩,
  ⟨"320", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"323", "Electric…", false, []⟩,
  ⟨"324", "Level Cr…", false, []⟩,
  ⟨"325", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"326", "Social S…", false, []⟩,
  ⟨"327", "Royal Ul…", false, []⟩,
  ⟨"328", "Ulster S…", false, []⟩,
  ⟨"329", "Restrict…", false, []⟩,
  ⟨"33", "Strangfo…", false, []⟩,
  ⟨"330", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"331", "Universi…", false, []⟩,
  ⟨"332", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Health a…", false, []⟩,
  ⟨"334", "Building…", false, []⟩,
  ⟨"335", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"336", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"337", "Linen an…", false, []⟩,
  ⟨"338", "Route B2…", false, []⟩,
  ⟨"339", "Finnis D…", false, []⟩,
  ⟨"34", "Taxis (C…", false, []⟩,
  ⟨"340", "Pensions…", false, []⟩,
  ⟨"341", "Trunk Ro…", false, []⟩,
  ⟨"342", "Access t…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"343", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"344", "Water (T…", true, ["- spent"]⟩,
  ⟨"345", "Dogs (Gr…", false, []⟩,
  ⟨"346", "Control …", false, []⟩,
  ⟨"347", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"348", "Suppleme…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"35", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"350", "Teachers…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

