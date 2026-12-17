import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"100", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Metallif…", true, ["- spent"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"107", "Forestry…", false, []⟩,
  ⟨"108", "Postgrad…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Weights …", false, ["Reg. 2 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"110", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"111", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"112", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Hotel Gr…", true, ["- rev. 201…"]⟩,
  ⟨"114", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Electric…", true, ["- spent"]⟩,
  ⟨"117", "Intoxica…", true, ["- expired"]⟩,
  ⟨"118", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"119", "National…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"127", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"128", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Motor Ve…", false, ["Am.- 197…"]⟩,
  ⟨"13", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"132", "Legal Ai…", false, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Welfare …", false, []⟩,
  ⟨"135", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"139", "Petty Se…", true, ["- spent"]⟩,
  ⟨"14", "Game Pre…", true, ["- expired"]⟩,
  ⟨"140", "Roads (S…", true, ["- spent"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Family A…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"144", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"145", "Magistra…", true, ["- spent"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"149", "Live Sto…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "103", "104", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "116", "117", "118", "119", "120", "121", "126", "127", "128", "129", "13", "131", "132", "134", "135", "138", "139", "140", "143", "144", "145", "147", "148", "149"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
