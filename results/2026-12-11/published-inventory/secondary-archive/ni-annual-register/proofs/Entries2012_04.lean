import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"244", "Tobacco …", false, []⟩,
  ⟨"245", "Industri…", false, []⟩,
  ⟨"246", "Tobacco …", false, []⟩,
  ⟨"247", "Goods Ve…", false, []⟩,
  ⟨"248", "Communit…", false, ["Reg. 2 a…"]⟩,
  ⟨"249", "Licensin…", false, []⟩,
  ⟨"25", "Spring T…", true, ["- rev. 201…"]⟩,
  ⟨"250", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"251", "Loading …", false, []⟩,
  ⟨"252", "Traffic …", false, []⟩,
  ⟨"253", "Off-Stre…", false, []⟩,
  ⟨"254", "Agricult…", false, []⟩,
  ⟨"255", "Health a…", false, ["Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12A…", "Reg. 13 …", "Sch. 2 a…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 9 i…"]⟩,
  ⟨"256", "Goods Ve…", false, ["Reg. 2 a…", "Reg. 3 a…", "Sch. ins…"]⟩,
  ⟨"257", "Goods Ve…", false, ["Pt. 1 am…", "Pt. 2 am…", "Pt. 3 am…", "Reg. 1 a…", "Reg. 1A …", "Regs 2 -…", "Reg. 5 a…", "Reg. 9A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Regs. 12…", "Reg. 13A…", "Reg. 15 …", "Reg. 16 …", "Sch. ins…"]⟩,
  ⟨"258", "Goods Ve…", false, []⟩,
  ⟨"259", "Optical …", false, []⟩,
  ⟨"26", "Registra…", false, []⟩,
  ⟨"260", "Goods Ve…", false, []⟩,
  ⟨"261", "Goods Ve…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 27 …", "Reg. 28 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"262", "Goods Ve…", false, []⟩,
  ⟨"263", "Race Rel…", false, []⟩,
  ⟨"264", "Social S…", false, []⟩,
  ⟨"265", "Pensions…", false, []⟩,
  ⟨"266", "Pensions…", false, []⟩,
  ⟨"267", "Hybrid S…", false, ["Rule 1 a…", "Rule 2 a…", "Rule 3 r…", "Rule 4 a…", "Rule 8 a…"]⟩,
  ⟨"268", "Criminal…", false, []⟩,
  ⟨"269", "Road Rac…", true, []⟩,
  ⟨"27", "Registra…", false, []⟩,
  ⟨"270", "Pension …", false, []⟩,
  ⟨"271", "Local Go…", false, []⟩,
  ⟨"272", "Rules of…", false, []⟩,
  ⟨"273", "Rules of…", false, []⟩,
  ⟨"274", "M3 Motor…", false, []⟩,
  ⟨"275", "Upper Du…", false, []⟩,
  ⟨"276", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"277", "Prohibit…", false, []⟩,
  ⟨"278", "Road Rac…", true, []⟩,
  ⟨"279", "Local Go…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

