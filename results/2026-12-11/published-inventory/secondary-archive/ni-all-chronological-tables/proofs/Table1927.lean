import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Agricult…", true, ["- spent"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"106", "Excheque…", false, []⟩,
  ⟨"107", "Prisons,…", true, ["- spent"]⟩,
  ⟨"108", "Prisons,…", true, ["- spent"]⟩,
  ⟨"109", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Petty Se…", true, ["- spent"]⟩,
  ⟨"111", "Petty Se…", true, ["- spent"]⟩,
  ⟨"112", "Petty Se…", true, ["- spent"]⟩,
  ⟨"113", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Contribu…", true, ["- spent"]⟩,
  ⟨"118", "Parliame…", true, ["- expired"]⟩,
  ⟨"119", "Parliame…", true, ["- expired"]⟩,
  ⟨"12", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"120", "Collecti…", false, ["Am. - 19…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"124", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"127", "Dangerou…", true, ["- spent"]⟩,
  ⟨"128", "Bakehous…", true, ["- rev. 196…"]⟩,
  ⟨"129", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Malone T…", true, ["- rev. 192…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"133", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"134", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Public H…", true, ["- spent"]⟩,
  ⟨"138", "Sale of …", true, ["- rev. 198…"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Labourer…", true, ["- spent"]⟩,
  ⟨"140", "Local", true, []⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "County C…", true, ["- spent"]⟩,
  ⟨"143", "Compensa…", true, ["- spent"]⟩,
  ⟨"144", "Public S…", true, ["- spent"]⟩,
  ⟨"145", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"146", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Destruct…", true, ["- rev. 193…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Drainage…", true, ["- spent"]⟩,
  ⟨"150", "Sale of …", true, ["- spent"]⟩,
  ⟨"151", "Public H…", true, ["- spent"]⟩,
  ⟨"152", "Public H…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["102", "105", "106", "107", "108", "109", "110", "111", "112", "113", "115", "117", "118", "119", "12", "120", "123", "124", "126", "127", "128", "129", "130", "131", "132", "133", "134", "137", "138", "14", "142", "143", "144", "145", "146", "147", "15", "150", "151", "152"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .expired, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent] := by decide +kernel
