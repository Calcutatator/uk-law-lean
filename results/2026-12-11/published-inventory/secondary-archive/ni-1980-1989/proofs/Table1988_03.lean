import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"236", "Industri…", false, []⟩,
  ⟨"237", "Wages (1…", false, []⟩,
  ⟨"238", "Wages Co…", false, []⟩,
  ⟨"239", "Wages Co…", false, []⟩,
  ⟨"24", "Dangerou…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Pneumoco…", false, ["Reg. 3 a…", "Reg. 5 m…", "Regs. 5,…", "Reg. 6 m…", "Reg. 7 a…", "Reg. 7 m…", "Sch. sub…", "Sch. am.…"]⟩,
  ⟨"243", "Agricult…", false, []⟩,
  ⟨"244", "River Co…", false, []⟩,
  ⟨"245", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"246", "General …", true, ["- rev. 199…"]⟩,
  ⟨"247", "Medicine…", false, []⟩,
  ⟨"248", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"249", "Commissi…", false, ["- rev. wit…"]⟩,
  ⟨"25", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"250", "Disabled…", false, []⟩,
  ⟨"251", "Road Rac…", true, []⟩,
  ⟨"252", "Roads (T…", true, []⟩,
  ⟨"253", "Agricult…", false, []⟩,
  ⟨"254", "Social S…", false, []⟩,
  ⟨"255", "Legal Ai…", false, []⟩,
  ⟨"256", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"257", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"258", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"260", "Road Rac…", true, []⟩,
  ⟨"261", "Road Rac…", true, []⟩,
  ⟨"262", "Ulster S…", false, ["Reg. 5 a…"]⟩,
  ⟨"263", "Ionising…", true, ["- rev. 200…"]⟩,
  ⟨"264", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"265", "Agricult…", false, []⟩,
  ⟨"266", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Industri…", false, []⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Road Rac…", true, []⟩,
  ⟨"27", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"270", "Road Rac…", true, []⟩,
  ⟨"271", "Health a…", false, []⟩,
  ⟨"272", "Road Rac…", true, []⟩,
  ⟨"273", "Child Be…", false, []⟩,
  ⟨"274", "Income S…", false, ["Reg. 2 r…", "Regs. 4,…", "Sch. rev…"]⟩,
  ⟨"275", "Income S…", false, []⟩,
  ⟨"276", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"277", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"278", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"279", "Set-Asid…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Regs. 8,…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 s…", "Schs. 4,…"]⟩,
  ⟨"28", "Route DR…", false, []⟩,
  ⟨"280", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"281", "Magistra…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["236", "237", "238", "239", "24", "240", "241", "242", "243", "245", "246", "249", "25", "250", "253", "254", "255", "256", "257", "258", "259", "26", "262", "263", "264", "265", "266", "267", "268", "27", "271", "273", "274", "275", "276", "277", "278", "279", "280", "281"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
