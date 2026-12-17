import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"248", "Justice …", false, []⟩,
  ⟨"249", "Food Inf…", false, []⟩,
  ⟨"25", "Pensions…", false, []⟩,
  ⟨"250", "Welfare …", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21A…", "Reg. 30 …"]⟩,
  ⟨"251", "Food Saf…", false, ["Reg. 2 a…", "Reg. 8 i…", "Reg. 8 s…", "Sch. 1 s…", "Sch. 3 a…"]⟩,
  ⟨"252", "Renewabl…", false, []⟩,
  ⟨"253", "Welfare …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 10 …", "Reg. 14 …", "Reg. 18 …", "Reg. 20 …", "Reg. 21A…", "Reg. 21B…", "Reg. 21 …", "Reg. 22 …", "Regs. 22…", "Reg. 32 …"]⟩,
  ⟨"254", "Welfare …", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 17 …", "Reg. 24 …", "Reg. 30 …", "Reg. 36 …", "Regs. 38…", "Reg. 38A…", "Reg. 38D…", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Regs. 44…"]⟩,
  ⟨"255", "Register…", false, []⟩,
  ⟨"256", "Road Rac…", true, []⟩,
  ⟨"257", "Landlord…", false, []⟩,
  ⟨"258", "Housing …", true, ["- rev. 201…"]⟩,
  ⟨"259", "Plant He…", false, []⟩,
  ⟨"26", "Rates (S…", false, []⟩,
  ⟨"260", "Road Rac…", true, []⟩,
  ⟨"261", "Road Rac…", true, []⟩,
  ⟨"262", "One-Way …", false, []⟩,
  ⟨"263", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"264", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"265", "Withdraw…", true, []⟩,
  ⟨"266", "Control …", false, []⟩,
  ⟨"267", "Railways…", false, []⟩,
  ⟨"268", "Juries (…", false, []⟩,
  ⟨"269", "Fair Emp…", true, ["- rev. 202…"]⟩,
  ⟨"27", "Planning…", false, []⟩,
  ⟨"270", "Discreti…", false, ["Reg. 3 a…", "Reg. 12 …", "Reg. 15 …", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"271", "Roads (S…", false, ["Reg. 23A…", "Sch. 3 r…"]⟩,
  ⟨"272", "Roads (S…", false, ["Sch. 3 r…"]⟩,
  ⟨"273", "Parking …", false, []⟩,
  ⟨"274", "Care Tri…", false, []⟩,
  ⟨"275", "Road Rac…", true, []⟩,
  ⟨"276", "Waiting …", false, []⟩,
  ⟨"277", "Waiting …", false, []⟩,
  ⟨"278", "One-Way …", false, []⟩,
  ⟨"279", "Waiting …", false, []⟩,
  ⟨"28", "Emission…", false, ["Reg. 2 a…"]⟩,
  ⟨"280", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"281", "One-Way …", false, []⟩,
  ⟨"282", "Prohibit…", false, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Parking …", false, ["Art. 1 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩
]
private def catalogueNumbers : List String := ["248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
