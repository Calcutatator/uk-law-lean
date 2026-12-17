import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"507", "Electric…", false, []⟩,
  ⟨"508", "Transmis…", true, ["- rev. 201…"]⟩,
  ⟨"509", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"51", "Social S…", false, []⟩,
  ⟨"510", "Sexual O…", false, []⟩,
  ⟨"511", "Institut…", false, []⟩,
  ⟨"52", "Measurin…", false, []⟩,
  ⟨"53", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"54", "Electric…", false, []⟩,
  ⟨"55", "Offshore…", true, ["- rev. 201…"]⟩,
  ⟨"56", "Police S…", false, []⟩,
  ⟨"57", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"58", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"59", "Bluetong…", false, []⟩,
  ⟨"6", "One-Way …", false, []⟩,
  ⟨"60", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"61", "Traffic …", false, []⟩,
  ⟨"62", "Waiting …", false, []⟩,
  ⟨"63", "Traffic …", false, []⟩,
  ⟨"64", "One-Way …", false, []⟩,
  ⟨"65", "Pensions…", false, []⟩,
  ⟨"66", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"67", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"68", "Rate Rel…", false, []⟩,
  ⟨"69", "Social S…", false, []⟩,
  ⟨"7", "Parking …", false, ["Art. 1 a…", "Art. 3A …", "Art. 4 a…", "Sch. am.…"]⟩,
  ⟨"70", "Daily Pr…", false, []⟩,
  ⟨"71", "Parking …", false, ["Art. 1 a…", "Art. 2 a…", "Sch. 1 a…"]⟩,
  ⟨"72", "Kirk Roa…", false, []⟩,
  ⟨"73", "Pneumoco…", false, []⟩,
  ⟨"74", "Off-Stre…", false, []⟩,
  ⟨"75", "Waste (A…", false, []⟩,
  ⟨"76", "Conduct …", false, []⟩,
  ⟨"77", "Producer…", false, []⟩,
  ⟨"78", "Penalty …", false, []⟩,
  ⟨"79", "Special …", false, ["Reg. 3 a…"]⟩,
  ⟨"8", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"80", "Loading …", false, []⟩,
  ⟨"81", "Disabili…", false, []⟩,
  ⟨"82", "Meat Pro…", true, ["- rev. 201…"]⟩,
  ⟨"83", "Pig Prod…", false, []⟩,
  ⟨"84", "Guarante…", false, []⟩,
  ⟨"85", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Road Rac…", true, []⟩,
  ⟨"87", "Prescrip…", false, []⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "Meat (Of…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Parking …", false, []⟩,
  ⟨"90", "Recovery…", false, []⟩,
  ⟨"91", "Health a…", false, []⟩,
  ⟨"92", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"93", "Welfare …", false, []⟩,
  ⟨"94", "Insolven…", false, []⟩,
  ⟨"95", "Certific…", false, []⟩,
  ⟨"96", "Health a…", false, []⟩,
  ⟨"97", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"98", "Eggs and…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["507", "508", "51", "510", "511", "52", "53", "54", "55", "56", "59", "60", "63", "65", "67", "68", "69", "70", "73", "75", "76", "77", "78", "79", "81", "82", "83", "84", "85", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
