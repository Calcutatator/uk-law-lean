import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Damages …", false, []⟩,
  ⟨"244", "Health a…", false, []⟩,
  ⟨"245", "Health a…", false, []⟩,
  ⟨"246", "Parking …", false, []⟩,
  ⟨"247", "Parking …", false, []⟩,
  ⟨"248", "Gas (Des…", false, []⟩,
  ⟨"249", "Waiting …", false, []⟩,
  ⟨"25", "Welfare …", false, []⟩,
  ⟨"250", "Taxis (B…", false, []⟩,
  ⟨"251", "Parking …", false, []⟩,
  ⟨"252", "County C…", false, []⟩,
  ⟨"253", "Domestic…", false, []⟩,
  ⟨"254", "Family P…", false, []⟩,
  ⟨"255", "Magistra…", false, []⟩,
  ⟨"256", "Governme…", false, []⟩,
  ⟨"257", "Parking …", false, []⟩,
  ⟨"258", "Parking …", false, []⟩,
  ⟨"259", "Waiting …", false, []⟩,
  ⟨"26", "Charitie…", false, []⟩,
  ⟨"260", "Parking …", false, []⟩,
  ⟨"261", "Industri…", false, []⟩,
  ⟨"262", "Parking …", false, []⟩,
  ⟨"263", "Educatio…", false, []⟩,
  ⟨"264", "Parking …", false, []⟩,
  ⟨"265", "Private …", false, []⟩,
  ⟨"266", "Parking …", false, []⟩,
  ⟨"267", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"268", "Loading …", false, []⟩,
  ⟨"269", "Waiting …", false, []⟩,
  ⟨"27", "Housing …", false, []⟩,
  ⟨"270", "Prohibit…", false, []⟩,
  ⟨"271", "Parking …", false, []⟩,
  ⟨"272", "Scallop …", false, []⟩,
  ⟨"273", "Coshquin…", false, []⟩,
  ⟨"274", "Whitehou…", false, []⟩,
  ⟨"275", "Sulphur …", false, []⟩,
  ⟨"276", "General …", false, []⟩,
  ⟨"277", "Parking …", false, []⟩,
  ⟨"278", "Bus Lane…", false, []⟩,
  ⟨"279", "Parking …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

