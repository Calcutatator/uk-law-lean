import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"243", "Family P…", false, []⟩,
  ⟨"244", "Divorce …", false, []⟩,
  ⟨"245", "Welfare …", false, []⟩,
  ⟨"246", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"247", "Electric…", false, []⟩,
  ⟨"248", "Eggs and…", false, []⟩,
  ⟨"249", "Industri…", false, []⟩,
  ⟨"25", "Fishing …", false, []⟩,
  ⟨"250", "Road Rac…", true, []⟩,
  ⟨"251", "Road Rac…", true, []⟩,
  ⟨"252", "Road Rac…", true, []⟩,
  ⟨"253", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"254", "Prohibit…", false, []⟩,
  ⟨"255", "One-Way …", false, []⟩,
  ⟨"256", "Health a…", false, []⟩,
  ⟨"257", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"258", "Animal B…", true, ["- rev. 201…"]⟩,
  ⟨"259", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"26", "Social S…", false, []⟩,
  ⟨"260", "Welfare …", false, []⟩,
  ⟨"261", "Railways…", false, []⟩,
  ⟨"262", "Further …", true, ["- rev. 201…"]⟩,
  ⟨"263", "Foyle Ar…", false, []⟩,
  ⟨"264", "Charitie…", false, []⟩,
  ⟨"265", "Employme…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 8 a…", "Reg. 9 a…"]⟩,
  ⟨"266", "Road Rac…", true, []⟩,
  ⟨"267", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"268", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 12 …"]⟩,
  ⟨"269", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"27", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"270", "Prohibit…", false, []⟩,
  ⟨"271", "Road Rac…", true, []⟩,
  ⟨"272", "Road Rac…", true, []⟩,
  ⟨"273", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"274", "Parking …", false, ["Art. 2 r…"]⟩,
  ⟨"275", "Estragh …", false, []⟩,
  ⟨"276", "Disert R…", false, []⟩,
  ⟨"277", "Addition…", false, []⟩,
  ⟨"278", "Dogs (Fi…", false, []⟩,
  ⟨"279", "Dogs (Li…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
