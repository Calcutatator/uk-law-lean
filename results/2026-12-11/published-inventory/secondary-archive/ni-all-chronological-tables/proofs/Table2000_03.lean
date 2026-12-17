import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"261", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Stakehol…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 8 a…", "Reg. 10 …", "Regs. 10…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 14D…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 18A…", "Reg. 18B…", "Reg. 18C…", "Reg. 18E…", "Reg. 18F…", "Reg. 19 …", "Reg. 19A…", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"263", "Social S…", false, []⟩,
  ⟨"264", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"265", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"266", "Social S…", false, []⟩,
  ⟨"267", "Prison a…", false, []⟩,
  ⟨"268", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"269", "Road Rac…", true, []⟩,
  ⟨"27", "Class Si…", false, []⟩,
  ⟨"270", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"271", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"272", "Control …", false, []⟩,
  ⟨"273", "Control …", false, []⟩,
  ⟨"274", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"275", "East Bre…", false, []⟩,
  ⟨"276", "Route U1…", false, []⟩,
  ⟨"277", "Control …", false, []⟩,
  ⟨"278", "Magistra…", false, ["Rules 3,…", "Sch. am.…"]⟩,
  ⟨"279", "Magistra…", false, []⟩,
  ⟨"28", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"280", "Beck Str…", false, []⟩,
  ⟨"281", "Longland…", false, []⟩,
  ⟨"282", "County C…", false, []⟩,
  ⟨"283", "Watersid…", false, []⟩,
  ⟨"284", "Medicine…", false, []⟩,
  ⟨"285", "Medicine…", false, []⟩,
  ⟨"286", "Medicine…", false, []⟩,
  ⟨"287", "Meat (Di…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Roads (S…", false, ["Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"289", "Donegall…", false, []⟩,
  ⟨"29", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"290", "Route A2…", false, []⟩,
  ⟨"291", "Nicholso…", false, []⟩,
  ⟨"292", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"293", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Ship Str…", false, []⟩,
  ⟨"295", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"296", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"297", "Motor Ve…", false, []⟩,
  ⟨"298", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"299", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"3", "Social S…", false, []⟩,
  ⟨"30", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"300", "Magistra…", false, []⟩,
  ⟨"301", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"302", "Educatio…", false, []⟩,
  ⟨"303", "Food Irr…", true, ["- rev. 201…"]⟩,
  ⟨"304", "Medicine…", false, []⟩,
  ⟨"305", "Level Cr…", false, []⟩,
  ⟨"306", "Level Cr…", false, []⟩,
  ⟨"307", "Level Cr…", false, []⟩,
  ⟨"308", "Level Cr…", false, []⟩,
  ⟨"309", "Level Cr…", false, []⟩,
  ⟨"31", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Level Cr…", false, []⟩,
  ⟨"311", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Compulso…", false, []⟩,
  ⟨"313", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"314", "Police a…", true, ["- rev. 200…"]⟩,
  ⟨"315", "Royal Ul…", true, ["- rev. 201…"]⟩,
  ⟨"316", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"317", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"318", "Royal Ul…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 31 …"]⟩
]
private def catalogueNumbers : List String := ["261", "262", "263", "264", "265", "266", "267", "268", "27", "270", "278", "279", "282", "283", "287", "292", "293", "295", "296", "297", "298", "299", "3", "300", "301", "302", "303", "305", "306", "307", "308", "309", "310", "311", "312", "314", "315", "316", "317", "318"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
