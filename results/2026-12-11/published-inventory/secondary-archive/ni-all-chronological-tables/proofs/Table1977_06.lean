import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"364", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"365", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"366", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"367", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"368", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"369", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Valuatio…", true, ["- rev. SI …"]⟩,
  ⟨"370", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"372", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"373", "Paper Bo…", false, ["- rev. 197…"]⟩,
  ⟨"374", "Medicine…", true, ["- rev. SI …"]⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Local", true, []⟩,
  ⟨"377", "Local", true, []⟩,
  ⟨"378", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"379", "Local", true, []⟩,
  ⟨"38", "Land Reg…", false, []⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"382", "Heavy Go…", false, ["- rev. 198…"]⟩,
  ⟨"383", "Social S…", false, ["- rev. 197…"]⟩,
  ⟨"384", "Medicine…", false, ["- rev. 198…"]⟩,
  ⟨"385", "Medicine…", false, []⟩,
  ⟨"386", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"387", "Medicine…", true, ["- spent"]⟩,
  ⟨"388", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"389", "Medicine…", false, []⟩,
  ⟨"39", "Land Reg…", true, ["- rev. 197…"]⟩,
  ⟨"390", "Medicine…", false, ["Art. 2 a…"]⟩,
  ⟨"391", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"392", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"393", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"394", "Medicine…", false, []⟩,
  ⟨"4", "Social S…", false, []⟩,
  ⟨"40", "Roads (S…", false, ["Am. - 19…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"41", "Northern…", true, ["- spent"]⟩,
  ⟨"42", "Medicine…", true, ["- supersed…"]⟩,
  ⟨"43", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"49", "Industri…", false, []⟩,
  ⟨"5", "Patients…", true, ["- rev. 198…"]⟩,
  ⟨"50", "Industri…", false, []⟩,
  ⟨"51", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Fertilis…", true, ["- spent"]⟩,
  ⟨"53", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"54", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"55", "Maternit…", false, []⟩,
  ⟨"56", "Educatio…", true, ["- spent"]⟩,
  ⟨"57", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"58", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"59", "Lough Er…", true, ["- rev. 197…"]⟩,
  ⟨"6", "Social S…", true, ["- spent"]⟩,
  ⟨"60", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"61", "Compensa…", true, ["- spent"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Drift Ne…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["364", "365", "366", "367", "368", "369", "37", "370", "371", "372", "373", "378", "38", "380", "381", "382", "383", "39", "4", "40", "41", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "65"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
