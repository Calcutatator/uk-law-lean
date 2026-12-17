import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"452", "Upper Ne…", false, []⟩,
  ⟨"453", "A2 Warre…", false, []⟩,
  ⟨"454", "Bus Lane…", false, ["Art. 2 a…", "Arts. 3 …"]⟩,
  ⟨"455", "Local Go…", false, []⟩,
  ⟨"456", "Off-Stre…", false, []⟩,
  ⟨"457", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"458", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"459", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"46", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"460", "Seeds (M…", false, ["- rev. wit…"]⟩,
  ⟨"461", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"462", "Valuatio…", true, ["- rev. 201…"]⟩,
  ⟨"463", "County C…", false, []⟩,
  ⟨"464", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"465", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"466", "Protecti…", false, []⟩,
  ⟨"467", "Youth Ju…", false, []⟩,
  ⟨"468", "Criminal…", false, []⟩,
  ⟨"469", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"47", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"470", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"471", "Dunboe G…", false, []⟩,
  ⟨"472", "Route B3…", false, []⟩,
  ⟨"473", "Ormeau R…", false, []⟩,
  ⟨"474", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"475", "Occupati…", false, []⟩,
  ⟨"476", "Police (…", false, []⟩,
  ⟨"477", "Primary …", false, []⟩,
  ⟨"478", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"479", "Disabili…", false, ["Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"48", "Motor Ve…", false, []⟩,
  ⟨"480", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"481", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Food Saf…", false, []⟩,
  ⟨"483", "Medicine…", false, []⟩,
  ⟨"484", "Motor Cy…", false, []⟩,
  ⟨"485", "T2 Belfa…", false, []⟩,
  ⟨"486", "Motor Cy…", false, []⟩,
  ⟨"487", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"488", "Sales, M…", false, []⟩,
  ⟨"489", "Planning…", false, []⟩,
  ⟨"49", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"490", "T9 Belfa…", false, []⟩,
  ⟨"491", "Identifi…", true, ["- rev. 200…"]⟩,
  ⟨"492", "Disease …", true, ["- rev. 201…"]⟩,
  ⟨"493", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"494", "Fair Emp…", false, ["Sch. am.…", "Sch. sub…"]⟩,
  ⟨"495", "Less Fav…", false, []⟩,
  ⟨"496", "Companie…", false, []⟩,
  ⟨"497", "Horse Pa…", true, ["- rev. 201…"]⟩,
  ⟨"498", "Farm Nut…", true, ["- rev. 200…"]⟩,
  ⟨"499", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Prescrip…", false, []⟩,
  ⟨"50", "Disabili…", false, []⟩
]
private def catalogueNumbers : List String := ["455", "458", "459", "46", "460", "461", "462", "463", "464", "466", "467", "468", "469", "47", "474", "475", "476", "477", "478", "479", "48", "480", "481", "482", "484", "486", "487", "488", "489", "49", "491", "492", "493", "494", "495", "496", "497", "498", "499", "50"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
