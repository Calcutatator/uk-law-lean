import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"394", "Public U…", false, []⟩,
  ⟨"395", "Energy P…", false, []⟩,
  ⟨"396", "Civil Le…", false, []⟩,
  ⟨"397", "Legal Ai…", false, []⟩,
  ⟨"398", "Magistra…", false, []⟩,
  ⟨"399", "Road Tra…", false, []⟩,
  ⟨"4", "Animal F…", false, ["Pt. 7 su…", "Reg. 2 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 18 …", "Reg. 19 …", "Sch. 1 s…"]⟩,
  ⟨"40", "Former R…", false, []⟩,
  ⟨"400", "Juries R…", false, []⟩,
  ⟨"401", "Waste (F…", false, []⟩,
  ⟨"402", "Level Cr…", false, []⟩,
  ⟨"403", "Level Cr…", false, []⟩,
  ⟨"404", "Level Cr…", false, []⟩,
  ⟨"405", "Magistra…", false, []⟩,
  ⟨"406", "Offshore…", false, ["Reg. 9 a…", "Reg. 32 …", "Reg. 34 …"]⟩,
  ⟨"407", "Human Me…", false, []⟩,
  ⟨"408", "Rathlin …", true, ["- rev. 202…"]⟩,
  ⟨"409", "Social S…", false, []⟩,
  ⟨"41", "Police (…", false, []⟩,
  ⟨"410", "Human Tr…", false, []⟩,
  ⟨"411", "Welfare …", false, []⟩,
  ⟨"412", "Building…", false, []⟩,
  ⟨"413", "Police S…", false, []⟩,
  ⟨"414", "Motor Ve…", true, ["- rev. 202…"]⟩,
  ⟨"415", "Caseins …", false, ["Reg. 2 a…"]⟩,
  ⟨"416", "Civil Le…", false, []⟩,
  ⟨"417", "Justice …", false, []⟩,
  ⟨"418", "Insolven…", false, []⟩,
  ⟨"419", "State Pe…", false, []⟩,
  ⟨"42", "Police (…", false, []⟩,
  ⟨"420", "Railways…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Regs. 8A…", "Reg. 9 a…", "Reg. 9A …", "Reg. 11 …", "Reg. 13 …", "Regs. 13…", "Reg. 13B…", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 25 …", "Reg. 30 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 37 …", "Reg. 43 …", "Reg. 44 …", "Reg. 46 …", "Reg. 48 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52A…", "Sch. 2 a…", "Sch. 3 s…", "Sch. 3A …"]⟩,
  ⟨"421", "Parking …", false, []⟩,
  ⟨"422", "Water Me…", false, []⟩,
  ⟨"423", "Occupati…", false, []⟩,
  ⟨"424", "Justice …", false, []⟩,
  ⟨"425", "Food Hyg…", false, []⟩,
  ⟨"426", "Court of…", false, []⟩,
  ⟨"427", "Mines Re…", false, ["Reg. 2 a…", "Reg. 44 …", "Reg. 45 …"]⟩,
  ⟨"428", "Waiting …", false, []⟩,
  ⟨"429", "Road (Sp…", false, []⟩
]
private def catalogueNumbers : List String := ["394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "42", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
