import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"477", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"478", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"479", "Magistra…", false, []⟩,
  ⟨"48", "Milk Mar…", false, ["Art. 3 a…", "Art. 3A …", "Art. 11 …", "Art. 13 …", "Art. 14 …", "Arts. 15…", "Art. 17 …", "Art. 19 …", "Art. 21 …", "Art. 27 …", "Art. 41 …", "Art. 44 …", "Art. 45 …", "Art. 46 …", "Art. 48 …", "Art. 58 …", "Arts. 61…", "Arts. 69…", "Art. 72 …", "Art. 74 …", "Art. 76 …"]⟩,
  ⟨"480", "County C…", false, []⟩,
  ⟨"481", "Roads (T…", true, []⟩,
  ⟨"482", "Angling …", true, ["- rev. 200…"]⟩,
  ⟨"483", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"484", "Plant He…", false, []⟩,
  ⟨"485", "Income S…", false, []⟩,
  ⟨"486", "Former R…", false, []⟩,
  ⟨"487", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"488", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"489", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"49", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"490", "Medicine…", false, []⟩,
  ⟨"491", "Medicine…", false, []⟩,
  ⟨"492", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"493", "Medicine…", false, []⟩,
  ⟨"494", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"495", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"496", "Animals …", false, []⟩,
  ⟨"497", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"498", "Rules of…", false, []⟩,
  ⟨"499", "Medicine…", false, []⟩,
  ⟨"5", "Diseases…", false, ["Applied …"]⟩,
  ⟨"50", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"51", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"52", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"53", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"54", "Medicine…", false, []⟩,
  ⟨"55", "Route A5…", false, []⟩,
  ⟨"56", "Consumer…", true, ["- rev. 200…"]⟩,
  ⟨"57", "Public U…", true, ["- rev. 199…"]⟩,
  ⟨"58", "Ashville…", false, []⟩,
  ⟨"59", "Road Rac…", true, []⟩,
  ⟨"6", "Trunk Ro…", false, []⟩,
  ⟨"60", "Road Rac…", true, []⟩,
  ⟨"61", "Road Rac…", true, []⟩,
  ⟨"62", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Enduring…", false, []⟩,
  ⟨"64", "Enduring…", false, ["Sch. Pt.…"]⟩,
  ⟨"65", "Personal…", false, []⟩,
  ⟨"66", "Road Rac…", true, []⟩,
  ⟨"67", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"68", "Criminal…", false, []⟩,
  ⟨"69", "Weights …", false, ["Art. 2 a…", "Art. 4 a…", "Art. 4 s…", "Art. 5 s…", "Art. 5 r…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 7 s…", "Art. 8 s…", "Art. 9 a…", "Art. 10 …", "Art. 12 …", "Art. 13 …", "Art. 14 …", "Arts. 15…", "Art. 17 …", "Art. 18 …", "Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"7", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"71", "Social F…", false, ["Regs. 1 …"]⟩,
  ⟨"72", "Pensions…", false, []⟩,
  ⟨"73", "Fairley …", false, []⟩,
  ⟨"74", "Former R…", false, []⟩,
  ⟨"75", "Industri…", false, []⟩,
  ⟨"76", "Friendly…", false, []⟩,
  ⟨"77", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"78", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"79", "Rules of…", false, []⟩,
  ⟨"8", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"80", "Legal Ad…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["477", "478", "479", "48", "480", "482", "483", "484", "485", "49", "494", "495", "496", "497", "498", "5", "50", "51", "52", "53", "56", "57", "62", "63", "64", "65", "67", "68", "69", "7", "70", "71", "72", "75", "76", "77", "78", "79", "8", "80"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
