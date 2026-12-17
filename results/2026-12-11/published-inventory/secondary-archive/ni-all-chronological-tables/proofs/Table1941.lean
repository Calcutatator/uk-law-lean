import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Temporar…", true, []⟩,
  ⟨"101", "Fire Pre…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Factorie…", true, ["- spent"]⟩,
  ⟨"103", "Feeding …", true, ["- spent"]⟩,
  ⟨"104", "Feeding …", true, ["- expired"]⟩,
  ⟨"105", "Storage …", true, ["- expired"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Live Sto…", true, ["- rev. 195…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Electric…", true, ["- spent"]⟩,
  ⟨"110", "Control …", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Blind Pe…", true, ["- spent"]⟩,
  ⟨"113", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"114", "Temporar…", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Feeding …", true, ["- expired"]⟩,
  ⟨"117", "Bricks a…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Unemploy…", true, ["- spent"]⟩,
  ⟨"119", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"12", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"120", "Electric…", true, ["- spent"]⟩,
  ⟨"121", "Essentia…", true, ["- rev. 194…"]⟩,
  ⟨"122", "Restrict…", true, ["- spent"]⟩,
  ⟨"123", "Temporar…", true, []⟩,
  ⟨"124", "Police (…", true, ["- rev. 194…"]⟩,
  ⟨"125", "Exercise…", true, ["- rev. 194…"]⟩,
  ⟨"126", "Intoxica…", true, ["- expired"]⟩,
  ⟨"127", "Lifting …", true, ["- expired"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Bacon In…", true, ["- spent"]⟩,
  ⟨"13", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Police (…", true, ["- rev.1945…"]⟩,
  ⟨"132", "Civil De…", true, ["- susp by …"]⟩,
  ⟨"133", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Workmen'…", false, ["Am. - 19…"]⟩,
  ⟨"135", "Variatio…", true, ["- spent"]⟩,
  ⟨"136", "Belfast …", true, ["- rev. 195…"]⟩,
  ⟨"137", "Feeding …", true, ["- spent"]⟩,
  ⟨"138", "Feeding …", true, ["- spent"]⟩,
  ⟨"139", "Min. of …", true, ["- spent"]⟩,
  ⟨"14", "Temporar…", true, []⟩,
  ⟨"140", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"141", "Petty Se…", false, []⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Temporar…", true, []⟩,
  ⟨"144", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"145", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"146", "Location…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Location…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["101", "102", "103", "104", "105", "107", "108", "11", "110", "112", "113", "116", "117", "118", "119", "12", "120", "121", "122", "124", "125", "126", "127", "129", "13", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "144", "145", "146", "147"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
