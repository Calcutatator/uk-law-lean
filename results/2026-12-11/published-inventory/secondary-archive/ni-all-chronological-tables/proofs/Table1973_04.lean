import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"261", "National…", true, ["- spent"]⟩,
  ⟨"262", "Industri…", false, []⟩,
  ⟨"263", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"266", "Wart Dis…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Health S…", false, []⟩,
  ⟨"268", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"269", "National…", true, ["- spent"]⟩,
  ⟨"27", "Local", false, []⟩,
  ⟨"270", "Schedule…", true, ["- rev. SI …"]⟩,
  ⟨"271", "National…", true, ["- spent"]⟩,
  ⟨"272", "Local Go…", false, []⟩,
  ⟨"273", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"275", "No Detai…", true, []⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Local", true, []⟩,
  ⟨"278", "Local Go…", false, []⟩,
  ⟨"279", "Local", true, []⟩,
  ⟨"28", "Police C…", false, ["- rev. 197…"]⟩,
  ⟨"280", "National…", true, ["- spent"]⟩,
  ⟨"281", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"282", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Local", true, []⟩,
  ⟨"284", "Local", true, []⟩,
  ⟨"285", "Local Go…", false, ["Am. - SI…"]⟩,
  ⟨"286", "Electora…", true, ["- rev. 197…"]⟩,
  ⟨"287", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"29", "Agricult…", false, []⟩,
  ⟨"290", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"292", "Milk and…", false, ["Am. - 19…"]⟩,
  ⟨"293", "Voluntar…", false, []⟩,
  ⟨"294", "Game Pre…", true, ["- expired"]⟩,
  ⟨"295", "Local Go…", false, []⟩,
  ⟨"296", "Health a…", false, []⟩,
  ⟨"297", "Gas Act …", false, []⟩,
  ⟨"298", "Gas (Dec…", false, ["Am. - 19…"]⟩,
  ⟨"299", "Local", true, []⟩,
  ⟨"3", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"30", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"300", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"301", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"302", "Local Go…", false, ["Am. - SI…"]⟩
]
private def catalogueNumbers : List String := ["261", "262", "263", "264", "265", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "278", "28", "280", "281", "282", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "3", "30", "300", "301", "302"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
