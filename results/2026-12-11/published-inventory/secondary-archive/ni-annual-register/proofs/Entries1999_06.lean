import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Income S…", false, []⟩,
  ⟨"316", "Road Rac…", true, []⟩,
  ⟨"317", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"318", "Road Rac…", true, []⟩,
  ⟨"319", "Road Rac…", true, []⟩,
  ⟨"32", "Scheme f…", false, ["Reg. 3 a…", "Sch. am.…"]⟩,
  ⟨"320", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"322", "Bovine S…", true, ["- rev. 200…"]⟩,
  ⟨"323", "Bovine S…", true, ["- rev. 200…"]⟩,
  ⟨"324", "Cattle P…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 10 …", "Reg. 13 …"]⟩,
  ⟨"325", "Waste an…", false, []⟩,
  ⟨"326", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"327", "Disabili…", false, []⟩,
  ⟨"328", "Game Bir…", false, []⟩,
  ⟨"329", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"33", "Construc…", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"330", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"331", "Electric…", false, []⟩,
  ⟨"332", "Control …", false, []⟩,
  ⟨"333", "Rules of…", false, []⟩,
  ⟨"334", "County C…", false, []⟩,
  ⟨"335", "Food (An…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Animal F…", true, ["- rev. 199…"]⟩,
  ⟨"337", "Educatio…", false, []⟩,
  ⟨"338", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"339", "Civil Ev…", false, []⟩,
  ⟨"34", "Construc…", false, []⟩,
  ⟨"340", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"342", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"343", "Educatio…", false, ["Reg. 3 r…"]⟩,
  ⟨"344", "Control …", false, ["Art. 6 r…", "Sch. 2 r…"]⟩,
  ⟨"345", "Route U1…", false, []⟩,
  ⟨"346", "Social S…", false, []⟩,
  ⟨"347", "Route A3…", false, []⟩,
  ⟨"348", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"349", "Child Be…", false, []⟩,
  ⟨"35", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"350", "Social S…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

