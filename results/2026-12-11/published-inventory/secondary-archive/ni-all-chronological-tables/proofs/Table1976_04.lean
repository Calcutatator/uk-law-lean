import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"263", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"264", "Petty Se…", false, []⟩,
  ⟨"265", "Petty Se…", false, []⟩,
  ⟨"266", "Petty Se…", false, []⟩,
  ⟨"267", "Petty Se…", false, []⟩,
  ⟨"268", "Local", true, []⟩,
  ⟨"269", "Artifici…", true, ["- spent"]⟩,
  ⟨"27", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"270", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"271", "Ulster S…", true, ["- rev. by …"]⟩,
  ⟨"272", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"273", "Milk Mar…", false, []⟩,
  ⟨"274", "Housing …", false, []⟩,
  ⟨"275", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"276", "Pensions…", false, []⟩,
  ⟨"277", "Pensions…", false, []⟩,
  ⟨"278", "Departme…", false, []⟩,
  ⟨"279", "Local", true, []⟩,
  ⟨"28", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"280", "Local", true, []⟩,
  ⟨"281", "Departme…", true, []⟩,
  ⟨"282", "Mourne C…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"284", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"285", "General …", true, ["- rev. 199…"]⟩,
  ⟨"286", "Industri…", false, []⟩,
  ⟨"287", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"288", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"289", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"29", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"291", "Water (T…", true, ["- spent"]⟩,
  ⟨"292", "State Sc…", true, ["- rev. 197…"]⟩,
  ⟨"293", "Councill…", true, ["- rev. 197…"]⟩,
  ⟨"294", "Housing …", false, []⟩,
  ⟨"295", "Housing …", false, []⟩,
  ⟨"296", "Beet See…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Vegetabl…", true, ["- rev. 199…"]⟩,
  ⟨"298", "Oil and …", true, ["- rev. 199…"]⟩,
  ⟨"299", "Fodder P…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"30", "Ulster S…", false, []⟩,
  ⟨"300", "Cereal S…", true, ["- rev. 199…"]⟩,
  ⟨"301", "Weights …", false, []⟩
]
private def catalogueNumbers : List String := ["263", "264", "265", "266", "267", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "28", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
