import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"208", "Medicine…", false, []⟩,
  ⟨"209", "Legal Ai…", false, []⟩,
  ⟨"21", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"210", "Road Rac…", true, []⟩,
  ⟨"211", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"212", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"213", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Food Lab…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Industri…", false, []⟩,
  ⟨"216", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"217", "Poisons …", false, []⟩,
  ⟨"218", "Poisons …", false, []⟩,
  ⟨"219", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"22", "Bus Perm…", false, ["Sch. am.…"]⟩,
  ⟨"220", "Game Bir…", false, []⟩,
  ⟨"221", "Water Qu…", true, ["- rev. 200…"]⟩,
  ⟨"222", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"223", "Marketin…", false, ["Reg. 6 r…"]⟩,
  ⟨"224", "Marketin…", false, []⟩,
  ⟨"225", "Public S…", false, []⟩,
  ⟨"226", "Road Rac…", true, []⟩,
  ⟨"227", "Road Rac…", true, []⟩,
  ⟨"228", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"229", "Food Pro…", false, []⟩,
  ⟨"23", "Buses (S…", false, ["Reg. 3 s…"]⟩,
  ⟨"230", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"231", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Road Rac…", true, []⟩,
  ⟨"233", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"234", "Social S…", false, []⟩,
  ⟨"235", "Medicine…", false, []⟩,
  ⟨"236", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"237", "Private …", true, ["- rev. 200…"]⟩,
  ⟨"238", "School A…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Off shor…", true, ["- rev. 199…"]⟩,
  ⟨"24", "Register…", false, []⟩,
  ⟨"240", "Motor Ve…", false, []⟩,
  ⟨"241", "On-Stree…", false, []⟩,
  ⟨"242", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

