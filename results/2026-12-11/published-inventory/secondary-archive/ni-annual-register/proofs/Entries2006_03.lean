import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Pharmace…", false, []⟩,
  ⟨"208", "Countrys…", false, []⟩,
  ⟨"209", "Environm…", false, []⟩,
  ⟨"21", "Insolven…", false, []⟩,
  ⟨"210", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"211", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"212", "Employme…", false, []⟩,
  ⟨"213", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Misuse o…", false, []⟩,
  ⟨"215", "Planning…", false, ["Rule. 2 …"]⟩,
  ⟨"216", "Loading …", false, []⟩,
  ⟨"217", "Ceramic …", true, ["- rev. 201…"]⟩,
  ⟨"218", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"219", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"22", "Insolven…", false, []⟩,
  ⟨"220", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"221", "Road Rac…", true, []⟩,
  ⟨"222", "Planning…", false, []⟩,
  ⟨"223", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"224", "Public A…", false, []⟩,
  ⟨"225", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"226", "Whole of…", false, []⟩,
  ⟨"227", "Bearnagh…", false, []⟩,
  ⟨"228", "Dunnalon…", false, []⟩,
  ⟨"229", "Dublin R…", false, []⟩,
  ⟨"23", "Insolven…", false, []⟩,
  ⟨"230", "Mountpot…", false, []⟩,
  ⟨"231", "Pensions…", false, []⟩,
  ⟨"232", "Agricult…", false, []⟩,
  ⟨"233", "Planning…", false, ["Rule 2 a…", "Rule 3 a…"]⟩,
  ⟨"234", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"235", "Gangmast…", false, []⟩,
  ⟨"236", "Road Rac…", true, []⟩,
  ⟨"237", "Railways…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 7A …", "Reg. 13 …", "Reg. 16A…", "Reg. 16 …", "Reg. 18 …", "Reg. 18A…", "Reg. 21 …", "Reg. 25 …", "Reg. 27 …", "Sch. 2 a…", "Sch. 3 s…", "Sch. 3 r…", "Sch. 6 i…", "Sch. 7 i…", "Sch. 7 a…"]⟩,
  ⟨"238", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"239", "Route C1…", false, []⟩,
  ⟨"24", "Insolven…", false, []⟩,
  ⟨"240", "Pharmace…", false, []⟩,
  ⟨"241", "Sales, M…", false, []⟩,
  ⟨"242", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

