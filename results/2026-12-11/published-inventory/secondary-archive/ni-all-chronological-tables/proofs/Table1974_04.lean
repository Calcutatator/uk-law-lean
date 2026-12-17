import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"264", "Pensions…", false, []⟩,
  ⟨"265", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Stock Tr…", false, []⟩,
  ⟨"267", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"268", "Road Hau…", true, ["- rev. 198…"]⟩,
  ⟨"269", "Laundry …", true, ["- rev. 198…"]⟩,
  ⟨"27", "Motor Fu…", false, []⟩,
  ⟨"270", "Laundry …", true, ["- rev. 198…"]⟩,
  ⟨"271", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"273", "Housing …", false, []⟩,
  ⟨"274", "Housing …", false, []⟩,
  ⟨"275", "Smoke Co…", false, ["- rev with…"]⟩,
  ⟨"276", "Gas (Met…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Pensions…", false, []⟩,
  ⟨"278", "Fox Dest…", false, []⟩,
  ⟨"279", "Pensions…", false, []⟩,
  ⟨"28", "Domestic…", true, ["- rev. 197…"]⟩,
  ⟨"280", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"281", "Weights …", true, ["- rev 1989…"]⟩,
  ⟨"282", "Weights …", true, ["- rev 1994…"]⟩,
  ⟨"283", "Weights …", true, ["- rev.1977…"]⟩,
  ⟨"284", "Pensions…", false, []⟩,
  ⟨"285", "Pensions…", false, []⟩,
  ⟨"286", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"287", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"288", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"289", "Livestoc…", false, []⟩,
  ⟨"29", "Domestic…", true, ["- rev. 197…"]⟩,
  ⟨"290", "No Detai…", true, []⟩,
  ⟨"291", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"292", "Ulster S…", false, []⟩,
  ⟨"293", "Royal Ul…", false, []⟩,
  ⟨"294", "Institut…", true, ["- spent"]⟩,
  ⟨"295", "Social S…", true, ["- expired"]⟩,
  ⟨"296", "Pensions…", false, ["Mod. - 1…"]⟩,
  ⟨"297", "Increase…", false, []⟩,
  ⟨"298", "Beef Sub…", false, []⟩,
  ⟨"299", "Northern…", true, ["- rev. SI …"]⟩,
  ⟨"3", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"30", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"300", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"301", "Firearm …", true, ["- rev. SI …"]⟩,
  ⟨"302", "Secondar…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["264", "265", "266", "267", "268", "269", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "296", "297", "298", "299", "3", "30", "300", "301", "302"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
