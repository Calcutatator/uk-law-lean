import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"389", "Taxis (2…", false, []⟩,
  ⟨"39", "Planning…", false, ["Reg. 5 a…"]⟩,
  ⟨"390", "Clifton …", false, []⟩,
  ⟨"391", "Loading …", false, []⟩,
  ⟨"392", "Carnbane…", false, []⟩,
  ⟨"393", "Taxi Lic…", false, ["Reg. 2 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 9 a…", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Sch. 1A …", "Sch. 1 s…", "Sch. 2 a…", "Sch. 4 s…"]⟩,
  ⟨"394", "Taxis (T…", false, ["Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 15 …", "Sch. 1 s…", "Sch. am.…"]⟩,
  ⟨"395", "Taxi Ope…", false, []⟩,
  ⟨"396", "Taxi Acc…", false, []⟩,
  ⟨"397", "Road Veh…", false, []⟩,
  ⟨"398", "Planning…", false, []⟩,
  ⟨"399", "European…", false, ["Reg. 13 …"]⟩,
  ⟨"4", "Motor Ve…", false, []⟩,
  ⟨"40", "Planning…", false, []⟩,
  ⟨"400", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 12 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"401", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"402", "Payment …", false, ["Reg. 3 a…"]⟩,
  ⟨"403", "Occupati…", false, []⟩,
  ⟨"404", "Social S…", false, []⟩,
  ⟨"405", "Firearms…", false, []⟩,
  ⟨"406", "Smoke Co…", false, []⟩,
  ⟨"407", "Disabled…", false, []⟩,
  ⟨"408", "Common A…", false, ["Sch. am.…"]⟩,
  ⟨"409", "Control …", false, []⟩,
  ⟨"41", "Motor Ve…", false, []⟩,
  ⟨"410", "Parking …", false, ["Art. 4 a…", "Art. 10 …", "Art. 20 …", "Art. 17 …"]⟩,
  ⟨"411", "Pensions…", false, ["Art. 1 a…"]⟩,
  ⟨"412", "HIV Test…", false, []⟩,
  ⟨"413", "Control …", false, []⟩,
  ⟨"414", "Parking …", false, ["Art. 6 a…", "Art. 7 a…", "Sch. 1 s…", "Sch. 3 a…"]⟩,
  ⟨"415", "Rules of…", false, []⟩,
  ⟨"416", "Roads (S…", false, []⟩,
  ⟨"417", "Concessi…", true, ["- rev. 201…"]⟩,
  ⟨"418", "Justice …", false, []⟩,
  ⟨"419", "Police S…", false, []⟩,
  ⟨"42", "Public S…", false, []⟩,
  ⟨"420", "Firefigh…", false, []⟩,
  ⟨"421", "Firefigh…", false, []⟩,
  ⟨"422", "Firefigh…", false, []⟩,
  ⟨"423", "Parking …", false, []⟩
]
private def catalogueNumbers : List String := ["389", "39", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "42", "420", "421", "422", "423"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
