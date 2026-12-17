import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Judgment…", true, ["- rev. 197…"]⟩,
  ⟨"10", "Cattle H…", false, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Family A…", false, []⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Training…", false, []⟩,
  ⟨"106", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"107", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"108", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Sheep He…", false, []⟩,
  ⟨"110", "Orchard …", false, []⟩,
  ⟨"111", "Ulster S…", false, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Petty Se…", false, ["Am.- 197…"]⟩,
  ⟨"114", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"115", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Cubic Me…", true, ["- rev. 197…"]⟩,
  ⟨"117", "Abrasive…", true, ["- rev. 199…"]⟩,
  ⟨"118", "Royal Ul…", false, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Superann…", false, []⟩,
  ⟨"120", "7% Ulste…", true, ["- rev. 197…"]⟩,
  ⟨"121", "7% Ulste…", false, []⟩,
  ⟨"122", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"125", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"126", "Licensin…", false, ["Am.- 197…"]⟩,
  ⟨"127", "Brush an…", false, []⟩,
  ⟨"128", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"129", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"13", "Superann…", false, []⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Erection…", false, []⟩,
  ⟨"132", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"133", "Health S…", true, ["- spent"]⟩,
  ⟨"134", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Census o…", true, ["- rev. 197…"]⟩,
  ⟨"139", "National…", true, ["- spent"]⟩,
  ⟨"14", "County C…", false, []⟩,
  ⟨"140", "Leasehol…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "101", "102", "103", "105", "106", "107", "108", "109", "11", "110", "111", "113", "114", "115", "116", "117", "118", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "131", "132", "133", "134", "137", "138", "139", "14", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
