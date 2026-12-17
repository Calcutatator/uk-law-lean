import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Rules of…", false, []⟩,
  ⟨"208", "Criminal…", false, []⟩,
  ⟨"209", "Criminal…", false, []⟩,
  ⟨"21", "Safeguar…", false, []⟩,
  ⟨"210", "Criminal…", false, []⟩,
  ⟨"211", "Further …", true, ["- rev. 201…"]⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"214", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"215", "Electric…", true, ["- rev. 201…"]⟩,
  ⟨"216", "Child Ma…", false, []⟩,
  ⟨"217", "Glen Roa…", false, []⟩,
  ⟨"218", "Frances …", false, []⟩,
  ⟨"219", "Newforge…", false, []⟩,
  ⟨"22", "Pensions…", false, []⟩,
  ⟨"220", "Contamin…", true, ["- rev. 201…"]⟩,
  ⟨"221", "Traffic …", false, []⟩,
  ⟨"222", "Railways…", false, []⟩,
  ⟨"223", "Swine Ve…", false, ["Reg. 7 a…", "Reg. 21 …", "Reg. 32 …", "Reg. 37 …"]⟩,
  ⟨"224", "On-Stree…", false, []⟩,
  ⟨"225", "Controll…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 s…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 r…", "Reg. 9 a…", "Reg. 12 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 25 …", "Reg. 26 …", "Reg. 29 …"]⟩,
  ⟨"226", "Foyle Ar…", false, []⟩,
  ⟨"227", "Health a…", false, []⟩,
  ⟨"228", "Social S…", false, []⟩,
  ⟨"229", "Products…", false, []⟩,
  ⟨"23", "Waiting …", false, []⟩,
  ⟨"230", "Rules of…", false, []⟩,
  ⟨"231", "Educatio…", false, []⟩,
  ⟨"232", "Court Fu…", false, []⟩,
  ⟨"233", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"234", "One-Way …", false, []⟩,
  ⟨"235", "Lylehill…", true, ["- rev. 201…"]⟩,
  ⟨"236", "Parking …", false, []⟩,
  ⟨"237", "Road Rac…", true, []⟩,
  ⟨"238", "Chemical…", false, ["Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5A …", "Reg. 6 a…", "Regs. 6 …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Regs. 14…"]⟩,
  ⟨"239", "Social S…", false, []⟩,
  ⟨"24", "Parking …", false, []⟩,
  ⟨"240", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"241", "Valuatio…", false, ["- rev. wit…"]⟩,
  ⟨"242", "Pensions…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

