import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"231", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"232", "Traffic …", false, []⟩,
  ⟨"233", "Temporar…", true, []⟩,
  ⟨"234", "Deposits…", true, ["- rev. 201…"]⟩,
  ⟨"235", "Litter (…", false, []⟩,
  ⟨"236", "Dog Foul…", false, []⟩,
  ⟨"237", "Litter C…", false, []⟩,
  ⟨"238", "Litter C…", false, []⟩,
  ⟨"239", "Moorland…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Regs. 10…"]⟩,
  ⟨"24", "Route C2…", false, []⟩,
  ⟨"240", "Fair Emp…", false, ["Art. 2 a…", "Arts. 5,…"]⟩,
  ⟨"241", "Control …", false, []⟩,
  ⟨"242", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"243", "Legal Ai…", false, []⟩,
  ⟨"244", "Road Rac…", true, []⟩,
  ⟨"245", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"246", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"247", "Firearms…", false, []⟩,
  ⟨"248", "Children…", false, []⟩,
  ⟨"249", "Route A3…", false, []⟩,
  ⟨"25", "Milk Mar…", false, ["Reg. 20 …", "Reg. 26 …", "Reg. 26A…"]⟩,
  ⟨"250", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Curricul…", false, []⟩,
  ⟨"252", "Game Bir…", false, []⟩,
  ⟨"253", "Temporar…", true, []⟩,
  ⟨"254", "Temporar…", true, []⟩,
  ⟨"255", "Judicial…", false, ["Reg. 4 a…", "Reg. 8 r…", "Reg. 20 …", "Reg. 28A…", "Reg. 29 …", "Regs. 33…", "Reg. 36A…", "Reg. 37 …"]⟩,
  ⟨"256", "Animals …", false, ["Reg. 73A…", "Sch. 2 a…"]⟩,
  ⟨"257", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Price In…", false, []⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"260", "Road Rac…", true, []⟩,
  ⟨"261", "Extingui…", false, []⟩,
  ⟨"262", "Duncrue …", false, []⟩,
  ⟨"263", "Extracti…", true, ["- rev. 201…"]⟩,
  ⟨"264", "Prison a…", false, []⟩,
  ⟨"265", "Road Rac…", true, []⟩,
  ⟨"266", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Fir Road…", false, []⟩,
  ⟨"268", "Experime…", false, []⟩,
  ⟨"269", "Water (T…", false, []⟩,
  ⟨"27", "Marketin…", false, []⟩,
  ⟨"270", "Road Rac…", true, []⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Road Rac…", true, []⟩,
  ⟨"273", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"274", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"275", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Route DR…", false, []⟩,
  ⟨"277", "Grammar …", true, ["- rev. 200…"]⟩,
  ⟨"278", "Road Rac…", true, []⟩,
  ⟨"279", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"28", "Marketin…", false, []⟩,
  ⟨"280", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "County C…", false, []⟩,
  ⟨"283", "Industri…", false, []⟩,
  ⟨"284", "Repairs …", true, ["- rev. 199…"]⟩,
  ⟨"285", "One-Way …", false, []⟩
]
private def catalogueNumbers : List String := ["231", "232", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "245", "246", "247", "248", "25", "250", "251", "252", "255", "256", "257", "258", "26", "263", "264", "266", "27", "273", "274", "275", "277", "279", "28", "280", "282", "283", "284", "285"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
