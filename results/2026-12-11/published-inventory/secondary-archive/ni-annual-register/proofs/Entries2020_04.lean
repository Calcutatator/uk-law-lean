import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"244", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"245", "Personal…", false, []⟩,
  ⟨"246", "Mental C…", false, []⟩,
  ⟨"247", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"248", "Maximum …", false, []⟩,
  ⟨"249", "Taxi Dri…", false, []⟩,
  ⟨"25", "Provisio…", false, []⟩,
  ⟨"250", "Health P…", false, []⟩,
  ⟨"251", "Posted W…", false, []⟩,
  ⟨"252", "Regulati…", true, ["- rev. 202…"]⟩,
  ⟨"253", "Health P…", false, []⟩,
  ⟨"254", "Health P…", false, []⟩,
  ⟨"255", "Health P…", false, []⟩,
  ⟨"256", "Health P…", false, []⟩,
  ⟨"257", "Parking …", false, []⟩,
  ⟨"258", "Killyval…", false, []⟩,
  ⟨"259", "Roads (S…", false, []⟩,
  ⟨"26", "Pneumoco…", false, []⟩,
  ⟨"260", "Roads (S…", false, []⟩,
  ⟨"261", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"262", "Financia…", false, []⟩,
  ⟨"263", "Parking …", false, []⟩,
  ⟨"264", "Parking …", false, []⟩,
  ⟨"265", "Seagoe I…", false, []⟩,
  ⟨"266", "Roads (S…", false, []⟩,
  ⟨"267", "Food Hyg…", false, []⟩,
  ⟨"268", "Pesticid…", false, []⟩,
  ⟨"269", "Genetica…", false, []⟩,
  ⟨"27", "Social S…", false, []⟩,
  ⟨"270", "Parking …", false, []⟩,
  ⟨"271", "Mount Pl…", false, []⟩,
  ⟨"272", "Organic …", false, []⟩,
  ⟨"273", "A26 Cran…", false, []⟩,
  ⟨"274", "Health P…", false, []⟩,
  ⟨"275", "Health P…", false, []⟩,
  ⟨"276", "Port Ser…", false, []⟩,
  ⟨"277", "Railways…", false, []⟩,
  ⟨"278", "Health P…", false, []⟩,
  ⟨"279", "Gas (Int…", false, ["Reg. 7 r…", "Reg. 12 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

