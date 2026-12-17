import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"244", "Roads (S…", false, []⟩,
  ⟨"245", "General …", false, []⟩,
  ⟨"246", "Road Rac…", true, []⟩,
  ⟨"247", "Road Rac…", true, []⟩,
  ⟨"248", "One-Way …", false, []⟩,
  ⟨"249", "Old Rect…", false, []⟩,
  ⟨"25", "Carrickf…", false, []⟩,
  ⟨"250", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"251", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"252", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"253", "Food Lab…", false, ["- rev. w/e…", "Regs. re…"]⟩,
  ⟨"254", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Schools …", false, []⟩,
  ⟨"256", "Schools …", false, []⟩,
  ⟨"257", "Industri…", false, []⟩,
  ⟨"258", "On-Stree…", false, []⟩,
  ⟨"259", "Control …", false, ["Sch. am.…"]⟩,
  ⟨"26", "Cadogan …", false, []⟩,
  ⟨"260", "Criminal…", false, []⟩,
  ⟨"261", "Children…", false, ["Sch. 1 a…"]⟩,
  ⟨"262", "Educatio…", false, ["Reg. 2 a…"]⟩,
  ⟨"263", "Social S…", false, []⟩,
  ⟨"264", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"265", "Pensions…", false, []⟩,
  ⟨"266", "Route A1…", false, []⟩,
  ⟨"267", "Occupati…", true, ["rev. w/e…"]⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"27", "Cattle I…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…"]⟩,
  ⟨"270", "Passenge…", false, []⟩,
  ⟨"271", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"272", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Students…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Employme…", false, []⟩,
  ⟨"275", "Road Rac…", true, []⟩,
  ⟨"276", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"277", "Railway …", false, []⟩,
  ⟨"278", "Superann…", true, ["- rev. 200…"]⟩,
  ⟨"279", "Cattle I…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7A …", "Reg. 8 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

