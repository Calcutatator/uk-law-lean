import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"240", "Motor Ve…", false, ["- rev. 200…"]⟩,
  ⟨"241", "Motor Ve…", false, []⟩,
  ⟨"242", "Products…", true, ["- rev. 201…"]⟩,
  ⟨"243", "Road Rac…", true, []⟩,
  ⟨"244", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"245", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"246", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"247", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"248", "Rehabili…", false, []⟩,
  ⟨"249", "Child Su…", false, ["Art. 2 r…"]⟩,
  ⟨"25", "Social S…", false, ["Reg. 1 s…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 s…"]⟩,
  ⟨"250", "Criminal…", false, []⟩,
  ⟨"251", "Legal Ai…", false, []⟩,
  ⟨"252", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"253", "Crown Co…", false, ["Reg. 1 r…", "Reg. 2 r…"]⟩,
  ⟨"254", "Rules of…", false, []⟩,
  ⟨"255", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"256", "Road Rac…", true, []⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"259", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"26", "Bishop S…", false, []⟩,
  ⟨"260", "Social S…", false, []⟩,
  ⟨"261", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"262", "Road Rac…", true, []⟩,
  ⟨"263", "Royal Ul…", false, []⟩,
  ⟨"264", "Rail Veh…", true, ["- rev. 201…"]⟩,
  ⟨"265", "Rail Veh…", true, ["- rev. 201…"]⟩,
  ⟨"266", "Off-Stre…", false, []⟩,
  ⟨"267", "Motor Ve…", false, ["- rev. 201…"]⟩,
  ⟨"268", "Communit…", false, []⟩,
  ⟨"269", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Dairy Pr…", true, ["- rev. 200…"]⟩,
  ⟨"270", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"271", "Beef Lab…", true, ["- rev. 200…"]⟩,
  ⟨"272", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"273", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"274", "Off-Stre…", false, []⟩,
  ⟨"275", "Bus Lane…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …"]⟩,
  ⟨"276", "Educatio…", false, ["Reg. 2 r…"]⟩,
  ⟨"277", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"278", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"279", "Local Go…", false, ["Pts. II …", "Reg. 2 a…", "Reg. 10 …", "Regs. 2 …", "Reg. 28 …", "Reg. 31 …", "Reg. 32 …", "Reg. 35 …", "Reg. 36 …", "Sch. 1 r…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"28", "Motor Ve…", false, []⟩,
  ⟨"280", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"281", "Industri…", false, []⟩,
  ⟨"282", "Sex Disc…", false, []⟩,
  ⟨"283", "Water (1…", false, []⟩,
  ⟨"284", "Control …", false, ["Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"285", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"286", "Catering…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Welfare …", false, []⟩
]
private def catalogueNumbers : List String := ["240", "241", "242", "244", "245", "246", "247", "248", "249", "25", "250", "251", "253", "254", "258", "259", "260", "261", "263", "264", "265", "267", "268", "269", "27", "270", "271", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
