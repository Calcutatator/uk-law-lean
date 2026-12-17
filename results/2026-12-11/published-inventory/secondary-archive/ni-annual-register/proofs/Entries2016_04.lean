import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Industri…", false, []⟩,
  ⟨"244", "Seed Mar…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 22 …", "Reg. 26A…", "Reg. 27 …", "Reg. 31A…", "Regs. 33…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"245", "Proceeds…", false, []⟩,
  ⟨"246", "Withdraw…", true, []⟩,
  ⟨"247", "Justice …", false, []⟩,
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
  ⟨"279", "Waiting …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

