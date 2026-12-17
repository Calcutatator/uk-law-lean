import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Abbey St…", false, []⟩,
  ⟨"208", "Code of …", false, []⟩,
  ⟨"209", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"21", "Child Su…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"210", "Bovines …", true, ["- rev. 200…"]⟩,
  ⟨"211", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"212", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"213", "Housing …", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 10A…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Sch. am.…"]⟩,
  ⟨"214", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"215", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"216", "Discreti…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"217", "Medical …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"218", "General …", true, ["- rev. 200…"]⟩,
  ⟨"219", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"22", "Social S…", false, []⟩,
  ⟨"220", "Cumberla…", false, []⟩,
  ⟨"221", "Prison a…", false, []⟩,
  ⟨"222", "Pharmace…", false, []⟩,
  ⟨"223", "Communit…", false, []⟩,
  ⟨"224", "Route B1…", false, []⟩,
  ⟨"225", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"226", "Gelatine…", true, ["- rev. 200…"]⟩,
  ⟨"227", "Income S…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Seed Pot…", false, []⟩,
  ⟨"229", "Departme…", false, []⟩,
  ⟨"23", "Social S…", false, ["Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"230", "Cycle La…", false, ["- rev. 200…"]⟩,
  ⟨"231", "Bus Lane…", false, ["- rev. 200…"]⟩,
  ⟨"232", "One-Way …", false, []⟩,
  ⟨"233", "Traffic …", false, []⟩,
  ⟨"234", "Road Rac…", true, []⟩,
  ⟨"235", "Road Rac…", true, []⟩,
  ⟨"236", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"237", "Compulso…", false, []⟩,
  ⟨"238", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"239", "Import a…", true, ["- rev. 200…"]⟩,
  ⟨"24", "Child Su…", false, []⟩,
  ⟨"240", "Motor Ve…", false, ["- rev. 200…"]⟩,
  ⟨"241", "Motor Ve…", false, []⟩,
  ⟨"242", "Products…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

