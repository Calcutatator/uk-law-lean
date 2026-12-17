import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "Alkali, …", false, []⟩,
  ⟨"193", "Public H…", false, []⟩,
  ⟨"194", "Airports…", false, []⟩,
  ⟨"195", "Roads (S…", false, ["Sch. 1 a…"]⟩,
  ⟨"196", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"197", "Royal Ul…", false, ["Part G i…", "Regs. 1A…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. F1 …", "Reg. F2 …", "Reg. F7A…", "Sch. sub…"]⟩,
  ⟨"198", "Aujeszky…", false, ["- rev. wit…"]⟩,
  ⟨"199", "Aujeszky…", false, ["- rev. wit…"]⟩,
  ⟨"2", "Disclosu…", false, []⟩,
  ⟨"20", "Preventi…", false, []⟩,
  ⟨"200", "Road Rac…", true, []⟩,
  ⟨"201", "Traffic …", false, []⟩,
  ⟨"202", "Pharmace…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 9 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"203", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Control …", false, []⟩,
  ⟨"206", "Temporar…", true, []⟩,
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
  ⟨"233", "Income-R…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "201", "202", "203", "204", "205", "207", "209", "21", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "228", "229", "23", "230", "231", "233"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
