import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"207", "NI Socia…", false, []⟩,
  ⟨"208", "Control …", false, []⟩,
  ⟨"209", "Control …", false, ["Art. 4, …"]⟩,
  ⟨"21", "Former D…", false, []⟩,
  ⟨"210", "Loading …", false, []⟩,
  ⟨"211", "Private …", false, ["Reg. 2 a…", "Reg. 18 …", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"212", "Water Su…", false, ["Reg. 2 a…", "Reg. 18 …", "Reg. 19 …", "Reg. 25 …", "Reg. 33 …", "Sch. 5 a…"]⟩,
  ⟨"213", "Rules of…", false, []⟩,
  ⟨"214", "Waiting …", false, ["Art. 1 a…", "Sch. am.…"]⟩,
  ⟨"215", "Parking …", false, []⟩,
  ⟨"216", "Welfare …", false, ["Art. 2 a…", "Art. 6 a…"]⟩,
  ⟨"217", "Credit U…", false, []⟩,
  ⟨"218", "Social S…", false, []⟩,
  ⟨"219", "Social S…", false, []⟩,
  ⟨"22", "Cusher R…", false, []⟩,
  ⟨"220", "Parking …", false, []⟩,
  ⟨"221", "Waste (f…", false, []⟩,
  ⟨"222", "Seed Mar…", false, []⟩,
  ⟨"223", "Recognit…", false, []⟩,
  ⟨"224", "Trade Un…", false, []⟩,
  ⟨"225", "Taxis (T…", false, []⟩,
  ⟨"226", "Trunk Ro…", false, []⟩,
  ⟨"227", "State Pe…", false, []⟩,
  ⟨"228", "State Pe…", false, []⟩,
  ⟨"229", "Ionising…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 22 …", "Reg. 33 …", "Reg. 35 …", "Reg. 36 …", "Reg. 38 …", "Sch. 10 …"]⟩,
  ⟨"23", "Coronati…", false, []⟩,
  ⟨"230", "Producer…", false, []⟩,
  ⟨"231", "Rates (U…", false, []⟩,
  ⟨"232", "Occupati…", false, []⟩,
  ⟨"233", "Novel Fo…", false, ["Reg. 4 a…", "Sch. 1 a…"]⟩,
  ⟨"234", "Withdraw…", true, []⟩,
  ⟨"235", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"236", "Roads (S…", false, []⟩,
  ⟨"237", "C161 Der…", false, []⟩,
  ⟨"238", "Waiting …", false, []⟩,
  ⟨"239", "Former C…", false, []⟩,
  ⟨"24", "Carryduf…", false, []⟩,
  ⟨"240", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"241", "Human Me…", false, []⟩,
  ⟨"242", "Social S…", false, []⟩,
  ⟨"25", "Motor Ve…", false, []⟩
]
private def catalogueNumbers : List String := ["207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "235", "236", "237", "238", "239", "24", "240", "241", "242", "25"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
