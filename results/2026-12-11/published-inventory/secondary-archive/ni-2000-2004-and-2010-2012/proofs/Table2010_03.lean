import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"208", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"209", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"21", "Rates (S…", true, ["- rev. 201…"]⟩,
  ⟨"210", "One-Way …", false, []⟩,
  ⟨"211", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"212", "Personal…", false, []⟩,
  ⟨"213", "Roads (S…", false, ["Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"214", "Rice Pro…", false, []⟩,
  ⟨"215", "Shore Ro…", false, []⟩,
  ⟨"216", "Water an…", false, []⟩,
  ⟨"217", "Biomass …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 8 a…", "Reg. 10 …", "Sch. ins…"]⟩,
  ⟨"218", "Census R…", true, ["- rev. 202…"]⟩,
  ⟨"219", "Industri…", false, []⟩,
  ⟨"22", "Health a…", false, []⟩,
  ⟨"220", "Common A…", false, ["Reg. 4 a…", "Reg. 5 s…", "Sch. sub…"]⟩,
  ⟨"221", "Flexible…", false, []⟩,
  ⟨"222", "Medical …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 16 …", "Sch. 1 a…"]⟩,
  ⟨"223", "Road Rac…", true, []⟩,
  ⟨"224", "Road Rac…", true, []⟩,
  ⟨"225", "Road Rac…", true, []⟩,
  ⟨"226", "Road Tra…", false, ["Sch. am.…"]⟩,
  ⟨"227", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 16A…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Sch. 1 s…", "Sch. 2 s…", "Sch. 3 s…", "Sch. 5 s…", "Sch. 6 a…", "Sch. 6 s…", "Sch. 7 a…"]⟩,
  ⟨"228", "Motor Ve…", false, ["Reg. 4 a…", "Reg. 7 a…", "Reg. 10 …"]⟩,
  ⟨"229", "Police A…", false, []⟩,
  ⟨"23", "Passenge…", false, []⟩,
  ⟨"230", "Agricult…", true, ["- rev. 201…"]⟩,
  ⟨"231", "Beef and…", false, ["- rev. wit…"]⟩,
  ⟨"232", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"233", "Industri…", false, []⟩,
  ⟨"234", "Further …", true, ["- rev. 201…"]⟩,
  ⟨"235", "Road Rac…", true, []⟩,
  ⟨"236", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"237", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Extingui…", false, []⟩,
  ⟨"239", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"24", "Specifie…", false, []⟩,
  ⟨"240", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"241", "Airfield…", false, []⟩,
  ⟨"242", "Devonshi…", false, []⟩,
  ⟨"243", "Glenshar…", false, []⟩
]
private def catalogueNumbers : List String := ["208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
