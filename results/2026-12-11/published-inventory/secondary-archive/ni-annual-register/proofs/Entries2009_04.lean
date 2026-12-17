import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Criminal…", false, []⟩,
  ⟨"244", "Waiting …", false, []⟩,
  ⟨"245", "Pension …", false, []⟩,
  ⟨"246", "Water Su…", true, ["- rev. 201…"]⟩,
  ⟨"247", "Meat (Of…", false, ["Reg. 2 a…", "Sch. 1 s…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"248", "Manufact…", false, []⟩,
  ⟨"249", "Pensions…", false, []⟩,
  ⟨"25", "Parking …", false, []⟩,
  ⟨"250", "Pensions…", false, []⟩,
  ⟨"251", "Horses (…", true, ["- rev. 201…"]⟩,
  ⟨"252", "Environm…", false, ["Regs. mo…", "Reg. 2A …", "Reg. 2B …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 26 …", "Reg. 29 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 6 i…"]⟩,
  ⟨"253", "Lands Tr…", true, ["- rev. 201…"]⟩,
  ⟨"254", "Groundwa…", false, ["Regs. am…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 7 s…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 s…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 23 …", "Sch. am.…", "Sch. ren…", "Sch. ins…", "Sch. 2 i…"]⟩,
  ⟨"255", "Water Su…", false, ["Reg. 1 r…", "Reg. 1 a…", "Reg. 4 a…", "Reg. 4 r…"]⟩,
  ⟨"256", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"257", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"258", "Food Irr…", false, ["Reg. 3 a…", "Reg. 5 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 s…", "Sch. 4 s…"]⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Parking …", false, []⟩,
  ⟨"260", "Natural …", false, []⟩,
  ⟨"261", "Social S…", false, []⟩,
  ⟨"262", "Social S…", false, []⟩,
  ⟨"263", "General …", false, []⟩,
  ⟨"264", "Rules of…", false, []⟩,
  ⟨"265", "Sexual O…", false, []⟩,
  ⟨"266", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"267", "Legal Ai…", false, []⟩,
  ⟨"268", "Parking …", false, ["Sch. 1 r…"]⟩,
  ⟨"269", "Tullynac…", false, []⟩,
  ⟨"27", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"270", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"271", "Industri…", false, []⟩,
  ⟨"272", "Building…", false, []⟩,
  ⟨"273", "Explosiv…", false, ["Preamble…", "Reg. 2 a…", "Reg. 3 a…", "Regs. 2,…", "Regs. 4,…", "Reg. 5A …", "Regs. 6 …", "Reg. 7 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Regs. 14…"]⟩,
  ⟨"274", "Motor Ha…", true, ["- rev. 201…"]⟩,
  ⟨"275", "Criminal…", false, []⟩,
  ⟨"276", "Housing …", false, []⟩,
  ⟨"277", "Main Str…", false, []⟩,
  ⟨"278", "Clifton …", false, []⟩,
  ⟨"279", "Parking …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

