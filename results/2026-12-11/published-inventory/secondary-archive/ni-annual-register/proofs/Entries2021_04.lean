import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Pensions…", false, []⟩,
  ⟨"244", "Occupati…", false, ["Sch. am.…"]⟩,
  ⟨"245", "New NAV …", false, []⟩,
  ⟨"246", "Occupati…", false, []⟩,
  ⟨"247", "Licensin…", false, []⟩,
  ⟨"248", "Housing …", false, []⟩,
  ⟨"249", "Universa…", false, []⟩,
  ⟨"25", "Superann…", false, []⟩,
  ⟨"250", "Health P…", false, []⟩,
  ⟨"251", "Health P…", false, []⟩,
  ⟨"252", "Financia…", false, []⟩,
  ⟨"253", "Employme…", false, []⟩,
  ⟨"254", "Allocati…", false, []⟩,
  ⟨"255", "Business…", false, []⟩,
  ⟨"256", "Road Rac…", true, []⟩,
  ⟨"257", "Postal A…", false, []⟩,
  ⟨"258", "Corporat…", false, []⟩,
  ⟨"259", "Corporat…", false, []⟩,
  ⟨"26", "Healthy …", false, []⟩,
  ⟨"260", "Educatio…", false, []⟩,
  ⟨"261", "Pensions…", false, []⟩,
  ⟨"262", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"263", "Parking …", false, []⟩,
  ⟨"264", "Prohibit…", false, []⟩,
  ⟨"265", "Urban Cl…", false, []⟩,
  ⟨"266", "Parking …", false, []⟩,
  ⟨"267", "Social S…", false, ["Reg. 1 r…"]⟩,
  ⟨"268", "High Str…", false, []⟩,
  ⟨"269", "Social S…", false, []⟩,
  ⟨"27", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"270", "Planning…", false, []⟩,
  ⟨"271", "Pension …", false, []⟩,
  ⟨"272", "Occupati…", false, []⟩,
  ⟨"273", "Parking …", false, []⟩,
  ⟨"274", "Health P…", false, []⟩,
  ⟨"275", "Prohibit…", false, ["Sch. am.…"]⟩,
  ⟨"276", "Health P…", false, []⟩,
  ⟨"277", "Social S…", false, []⟩,
  ⟨"278", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"279", "One-Way …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

