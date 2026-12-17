import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"238", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"239", "Route C1…", false, []⟩,
  ⟨"24", "Insolven…", false, []⟩,
  ⟨"240", "Pharmace…", false, []⟩,
  ⟨"241", "Sales, M…", false, []⟩,
  ⟨"242", "Industri…", false, []⟩,
  ⟨"243", "Unauthor…", false, []⟩,
  ⟨"244", "Unauthor…", false, []⟩,
  ⟨"245", "Legal Ai…", false, []⟩,
  ⟨"246", "Motor Ve…", false, []⟩,
  ⟨"247", "Public S…", false, []⟩,
  ⟨"248", "Public S…", false, []⟩,
  ⟨"249", "Public S…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Insolven…", false, ["Art. 3 a…"]⟩,
  ⟨"250", "Fire Ser…", false, []⟩,
  ⟨"251", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"252", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Pig Carc…", true, ["- rev. 201…"]⟩,
  ⟨"254", "Lagmore …", false, []⟩,
  ⟨"255", "Manageme…", false, []⟩,
  ⟨"256", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"257", "Fire and…", false, []⟩,
  ⟨"258", "Communit…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"259", "Planning…", false, []⟩,
  ⟨"26", "Insolven…", false, []⟩,
  ⟨"260", "Lands Tr…", false, []⟩,
  ⟨"261", "Employme…", false, ["Reg. 1 s…", "Reg. 7 a…", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 21 …", "Reg. 23 …", "Reg. 25 …", "Reg. 32 …", "Reg. 34 …", "Reg. 36 …", "Reg. 41 …", "Reg. 44 …", "Reg. 48 …", "Reg. 48A…", "Reg. 50 …", "Reg. 51 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 4 a…", "Sch. 5 r…", "Sch. 7 a…"]⟩,
  ⟨"262", "Industri…", false, ["Applied …", "Reg. 1 a…"]⟩,
  ⟨"263", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"264", "Misuse o…", false, ["Reg. 2 a…", "Regs. 2,…", "Reg. 11 …"]⟩,
  ⟨"265", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"266", "Planning…", false, []⟩,
  ⟨"267", "Route C1…", false, []⟩,
  ⟨"268", "Police S…", false, ["Regs. ap…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3A …", "Reg. 3 s…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6A …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 23 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 29 …", "Reg. 35 …", "Reg. 37 …", "Reg. 38 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch 5 am…"]⟩,
  ⟨"269", "Road Rac…", true, []⟩,
  ⟨"27", "Access t…", false, []⟩,
  ⟨"270", "Loading …", false, []⟩,
  ⟨"271", "Prohibit…", false, []⟩,
  ⟨"272", "Traffic …", false, []⟩,
  ⟨"273", "Child Su…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"274", "Passenge…", false, []⟩,
  ⟨"275", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"276", "Planning…", false, ["Order ap…", "Order re…", "Art. 12 …", "Sch. 7 r…"]⟩,
  ⟨"277", "Industri…", false, []⟩,
  ⟨"278", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"279", "Road Rac…", true, []⟩,
  ⟨"28", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"280", "Waste Ma…", false, ["Reg. 5 a…"]⟩,
  ⟨"281", "Drainage…", false, []⟩
]
private def catalogueNumbers : List String := ["238", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "268", "27", "273", "274", "276", "277", "278", "28", "280", "281"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
