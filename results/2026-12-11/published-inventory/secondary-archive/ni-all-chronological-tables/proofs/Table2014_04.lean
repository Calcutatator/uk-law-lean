import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"243", "Control …", false, ["Art. 3 r…", "Art. 5 r…", "Art. 9 r…", "Art. 10 …", "Art. 11 …", "Sch. 1 r…", "Schs. 2,…", "Sch. 4 r…"]⟩,
  ⟨"244", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"245", "Parking …", false, []⟩,
  ⟨"246", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"247", "One-Way …", false, []⟩,
  ⟨"248", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"249", "Smoke Co…", false, []⟩,
  ⟨"25", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"250", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"251", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"252", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"253", "Waste Ma…", false, []⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "Prohibit…", false, []⟩,
  ⟨"256", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"257", "A4 Sligo…", false, []⟩,
  ⟨"258", "Drumalla…", false, []⟩,
  ⟨"259", "Land Tri…", false, []⟩,
  ⟨"26", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"260", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 11 …", "Art. 12 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"261", "Misuse o…", false, []⟩,
  ⟨"262", "Misuse o…", false, []⟩,
  ⟨"263", "Jobseeke…", false, []⟩,
  ⟨"264", "Local Go…", false, []⟩,
  ⟨"265", "Police A…", false, []⟩,
  ⟨"266", "Brucello…", true, ["- rev. 201…"]⟩,
  ⟨"267", "Health a…", true, ["- rev. 201…"]⟩,
  ⟨"268", "A3 Porta…", false, []⟩,
  ⟨"269", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"27", "Rehabili…", false, []⟩,
  ⟨"270", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"271", "Roads (C…", false, ["Sch. 2 r…"]⟩,
  ⟨"272", "Latt Roa…", false, []⟩,
  ⟨"273", "A21 Ball…", false, []⟩,
  ⟨"274", "Attorney…", false, []⟩,
  ⟨"275", "Social S…", false, []⟩,
  ⟨"276", "Producer…", true, ["- rev. 201…"]⟩,
  ⟨"277", "Food Hyg…", false, []⟩,
  ⟨"278", "Penalty …", false, []⟩,
  ⟨"279", "Penalty …", false, []⟩
]
private def catalogueNumbers : List String := ["243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
