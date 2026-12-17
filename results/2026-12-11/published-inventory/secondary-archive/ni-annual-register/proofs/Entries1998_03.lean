import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"208", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"209", "Apple an…", false, []⟩,
  ⟨"21", "County C…", false, []⟩,
  ⟨"210", "Welfare …", false, []⟩,
  ⟨"211", "Road Rac…", true, []⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Road Rac…", true, []⟩,
  ⟨"214", "Road Rac…", true, []⟩,
  ⟨"215", "Road Rac…", true, []⟩,
  ⟨"216", "Hastings…", false, []⟩,
  ⟨"217", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"218", "Prescrip…", false, []⟩,
  ⟨"219", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"22", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"220", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"221", "Larne Ha…", false, ["Art. 6 a…"]⟩,
  ⟨"222", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"223", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"224", "Road Rac…", true, []⟩,
  ⟨"225", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"227", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"228", "Local Go…", false, []⟩,
  ⟨"229", "Occupati…", false, []⟩,
  ⟨"23", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"230", "Disabili…", false, []⟩,
  ⟨"231", "Sex Disc…", false, []⟩,
  ⟨"232", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"233", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"234", "Royal Gr…", false, []⟩,
  ⟨"235", "Police (…", false, []⟩,
  ⟨"236", "Urban Cl…", false, ["Art. 2 a…", "Sch. rev…"]⟩,
  ⟨"237", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Environm…", false, []⟩,
  ⟨"239", "Child Be…", false, []⟩,
  ⟨"24", "Bread an…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 9 r…", "Reg. 11 …", "Sch. 3 r…"]⟩,
  ⟨"240", "Royal Ul…", false, []⟩,
  ⟨"241", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"242", "Suspensi…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

