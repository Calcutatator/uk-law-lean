import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"500", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"501", "Police (…", false, []⟩,
  ⟨"502", "Justice …", false, []⟩,
  ⟨"503", "Medicine…", false, []⟩,
  ⟨"504", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"505", "General …", false, ["Reg. 2 a…", "Reg. 4 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …"]⟩,
  ⟨"506", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"507", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"508", "Blacks R…", false, []⟩,
  ⟨"509", "Marketin…", false, []⟩,
  ⟨"51", "Road Rac…", true, []⟩,
  ⟨"510", "Legal Ai…", false, []⟩,
  ⟨"511", "Prohibit…", false, []⟩,
  ⟨"512", "Common A…", false, []⟩,
  ⟨"513", "Lough Ne…", false, []⟩,
  ⟨"514", "Air Qual…", false, []⟩,
  ⟨"515", "Food wit…", true, ["- rev. 201…"]⟩,
  ⟨"516", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"517", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"518", "Recognit…", true, ["- rev. 201…"]⟩,
  ⟨"519", "Employme…", false, []⟩,
  ⟨"52", "Road Rac…", true, []⟩,
  ⟨"520", "Employme…", false, []⟩,
  ⟨"521", "Employme…", false, ["Reg. 4 a…", "Reg. 7 a…", "Reg. 14 …"]⟩,
  ⟨"522", "Foyle Ar…", false, []⟩,
  ⟨"523", "Game Pre…", false, []⟩,
  ⟨"524", "Energy (…", true, ["- rev. 200…"]⟩,
  ⟨"525", "Salmonel…", true, ["- rev. 200…"]⟩,
  ⟨"526", "County C…", false, []⟩,
  ⟨"527", "Magistra…", false, []⟩,
  ⟨"528", "Birch Pa…", false, []⟩,
  ⟨"529", "Medicine…", false, []⟩,
  ⟨"53", "Road Rac…", true, []⟩,
  ⟨"530", "Anti-soc…", false, []⟩,
  ⟨"531", "Criminal…", false, []⟩,
  ⟨"54", "Road Rac…", true, []⟩,
  ⟨"55", "Disabili…", false, []⟩,
  ⟨"56", "Northern…", false, []⟩,
  ⟨"57", "Northern…", false, []⟩,
  ⟨"58", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"59", "Dairy Pr…", true, ["- rev. 200…"]⟩,
  ⟨"6", "Dismissa…", false, []⟩,
  ⟨"60", "Occupati…", false, ["Regs. 2,…"]⟩,
  ⟨"61", "Emergenc…", false, ["Art. 2 s…"]⟩,
  ⟨"62", "Northern…", false, ["Art 1 am…", "Art. 5 r…", "Art. 5 a…"]⟩,
  ⟨"63", "Gas Safe…", false, ["Reg. 2 a…"]⟩,
  ⟨"64", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"65", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"66", "Footways…", false, []⟩,
  ⟨"67", "Motor Ve…", false, []⟩,
  ⟨"68", "Administ…", true, ["- rev. 202…"]⟩,
  ⟨"69", "Seed Pot…", false, []⟩
]
private def catalogueNumbers : List String := ["501", "502", "504", "505", "506", "507", "509", "510", "512", "513", "514", "515", "516", "517", "518", "519", "520", "521", "522", "523", "524", "525", "526", "527", "530", "531", "55", "56", "57", "59", "6", "60", "61", "62", "63", "64", "65", "67", "68", "69"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
