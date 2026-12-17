import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"207", "Biocidal…", false, ["- rev. wit…"]⟩,
  ⟨"208", "Electric…", false, ["Reg. 2 a…", "Reg. 10 …", "Sch. 2 a…"]⟩,
  ⟨"209", "Housing …", false, ["Reg. 2 r…"]⟩,
  ⟨"21", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"210", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"211", "Charitie…", false, []⟩,
  ⟨"212", "Fishing …", false, []⟩,
  ⟨"213", "Pension …", false, []⟩,
  ⟨"214", "Access t…", false, []⟩,
  ⟨"215", "Sea Fish…", false, []⟩,
  ⟨"216", "Disabili…", false, []⟩,
  ⟨"217", "Motor Ve…", false, []⟩,
  ⟨"218", "Goods Ve…", false, []⟩,
  ⟨"219", "Fish Lab…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"22", "Mental H…", false, []⟩,
  ⟨"220", "Food Add…", false, ["Reg. 2 a…", "Reg. 10 …", "Reg. 14 …", "Reg. 15 …", "Reg. 20 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"221", "Occupati…", false, []⟩,
  ⟨"222", "Pensions…", false, []⟩,
  ⟨"223", "Educatio…", false, []⟩,
  ⟨"224", "Goods Ve…", false, []⟩,
  ⟨"225", "NI Socia…", false, ["Reg. 3 a…", "Reg. 3 r…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 6 r…", "Reg. 6A …", "Reg. 8 r…"]⟩,
  ⟨"226", "Waiting …", false, []⟩,
  ⟨"227", "Cycle Ro…", false, []⟩,
  ⟨"228", "One-Way …", false, []⟩,
  ⟨"229", "Contamin…", false, ["Reg. 2 a…", "Reg. 3, …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…"]⟩,
  ⟨"23", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"230", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"231", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"232", "Lisburn …", false, []⟩,
  ⟨"233", "Frederic…", false, []⟩,
  ⟨"234", "C. 338 (…", false, []⟩,
  ⟨"235", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"236", "Train Dr…", false, []⟩,
  ⟨"237", "Railways…", false, []⟩,
  ⟨"238", "Local Go…", false, ["Art. 5 a…"]⟩,
  ⟨"239", "Lands Tr…", true, ["- rev. 201…"]⟩,
  ⟨"24", "Gas (App…", false, []⟩,
  ⟨"240", "Shore Ro…", false, []⟩,
  ⟨"241", "Waste (A…", false, []⟩,
  ⟨"242", "Parking …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
