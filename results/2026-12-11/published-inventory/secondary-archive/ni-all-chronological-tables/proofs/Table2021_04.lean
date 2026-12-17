import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"279", "One-Way …", false, []⟩,
  ⟨"28", "Loans fo…", false, []⟩,
  ⟨"280", "Parking …", false, ["Reg. 3 a…"]⟩
]
private def catalogueNumbers : List String := ["245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
