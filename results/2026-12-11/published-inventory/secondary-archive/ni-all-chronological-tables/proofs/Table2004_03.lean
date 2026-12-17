import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"257", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Bookmaki…", false, []⟩,
  ⟨"259", "Tribunal…", false, []⟩,
  ⟨"26", "Food (Ho…", true, ["- rev. 200…"]⟩,
  ⟨"260", "Local Go…", false, []⟩,
  ⟨"261", "Public I…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Legal Ai…", false, []⟩,
  ⟨"263", "Companie…", false, []⟩,
  ⟨"264", "Medicine…", false, []⟩,
  ⟨"265", "Traffic …", false, []⟩,
  ⟨"266", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"267", "Justice …", false, []⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Goods Ve…", false, []⟩,
  ⟨"27", "Superann…", false, []⟩,
  ⟨"270", "Carlisle…", false, []⟩,
  ⟨"271", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"272", "Loading …", false, []⟩,
  ⟨"273", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Oakfield…", false, []⟩,
  ⟨"275", "Companie…", false, ["Sch. am.…"]⟩,
  ⟨"276", "Street W…", false, []⟩,
  ⟨"277", "Controll…", false, []⟩,
  ⟨"278", "Milk Mar…", false, []⟩,
  ⟨"279", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"28", "Superann…", false, []⟩,
  ⟨"280", "Environm…", false, ["Pt. 3 ex…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"281", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"282", "One-Way …", false, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Bush Roa…", false, []⟩,
  ⟨"285", "Balnamor…", false, []⟩,
  ⟨"286", "Larne Ro…", false, []⟩,
  ⟨"287", "Lakeview…", false, []⟩,
  ⟨"288", "Circular…", false, []⟩,
  ⟨"289", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Superann…", false, []⟩,
  ⟨"290", "Food Saf…", false, []⟩,
  ⟨"291", "Back Str…", false, []⟩,
  ⟨"292", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"293", "One-Way …", false, []⟩,
  ⟨"294", "Level Cr…", false, []⟩,
  ⟨"295", "Level Cr…", false, []⟩,
  ⟨"296", "Back to …", false, []⟩,
  ⟨"297", "Landfill…", false, ["Mod. - 2…"]⟩,
  ⟨"298", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"299", "Magistra…", false, []⟩,
  ⟨"3", "Police S…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 15A…", "Reg. 15B…", "Reg. 17 …", "Reg. 20 …"]⟩,
  ⟨"30", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"300", "Social S…", false, ["Reg. 1 a…", "Regs. 2,…", "Regs. 4,…"]⟩,
  ⟨"301", "Justice …", false, []⟩,
  ⟨"302", "Marketin…", false, []⟩,
  ⟨"303", "Pedestri…", false, []⟩,
  ⟨"304", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"305", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"306", "Limited …", false, []⟩,
  ⟨"307", "Limited …", false, ["Appl. wi…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 h…", "Reg. 4 r…", "Reg. 5 a…", "Regs. 6 …", "Reg. 10 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"308", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"309", "Non-Dome…", true, ["- rev. 201…"]⟩,
  ⟨"31", "Police S…", false, []⟩
]
private def catalogueNumbers : List String := ["257", "258", "259", "26", "260", "261", "262", "263", "266", "267", "268", "269", "27", "273", "275", "276", "277", "278", "28", "280", "289", "29", "290", "294", "295", "296", "297", "299", "3", "30", "300", "301", "302", "304", "305", "306", "307", "308", "309", "31"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
