import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"398", "Communit…", false, []⟩,
  ⟨"399", "Food Pro…", false, []⟩,
  ⟨"4", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"40", "Waste an…", false, []⟩,
  ⟨"400", "Rehabili…", false, []⟩,
  ⟨"401", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"402", "Motor Ve…", false, []⟩,
  ⟨"403", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"404", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"405", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Income S…", false, []⟩,
  ⟨"407", "Food Pro…", false, []⟩,
  ⟨"408", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"409", "Street W…", true, ["- rev. 200…"]⟩,
  ⟨"41", "Social S…", false, ["Art. 18 …"]⟩,
  ⟨"410", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"411", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"412", "Occupati…", false, []⟩,
  ⟨"413", "Street W…", false, []⟩,
  ⟨"414", "Gaming (…", false, ["Art. 4 r…"]⟩,
  ⟨"415", "Gaming (…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Social S…", false, []⟩,
  ⟨"417", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Control …", false, []⟩,
  ⟨"419", "Misc. Fo…", false, ["- rev. 200…"]⟩,
  ⟨"42", "Guarante…", false, []⟩,
  ⟨"420", "Social S…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"421", "Fair Emp…", false, ["- rev. 200…"]⟩,
  ⟨"422", "Biocidal…", false, ["Regs. ap…", "Regs. re…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3A …", "Regs. 4 …", "Reg. 8 a…", "Regs. 9,…", "Regs. 13…", "Regs. 14…", "Reg. 15A…", "Regs. 16…", "Reg. 23 …", "Reg. 24 …", "Reg. 37 …", "Reg. 39 …", "Reg. 39A…", "Sch. 2 r…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 5A …", "Sch. 6 a…", "Sch. 7 a…", "Sch. 11 …", "Sch. 11A…", "Sch. 12 …", "Sch. 10 …"]⟩,
  ⟨"423", "New Deal…", false, []⟩,
  ⟨"424", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Off-Stre…", false, []⟩,
  ⟨"426", "Legal Ai…", false, []⟩,
  ⟨"427", "One-Way …", false, []⟩,
  ⟨"428", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"429", "Poultry …", true, ["- rev. 201…"]⟩,
  ⟨"43", "Countrys…", false, ["- rev. wit…"]⟩,
  ⟨"430", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Misuse o…", false, ["Sch. 1 a…"]⟩,
  ⟨"432", "Magistra…", false, []⟩,
  ⟨"433", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"434", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"435", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"436", "Radiatio…", true, ["- rev. 201…"]⟩,
  ⟨"437", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"438", "Welfare …", false, ["Art. 2 r…"]⟩,
  ⟨"439", "Disabili…", false, []⟩
]
private def catalogueNumbers : List String := ["398", "399", "4", "40", "400", "401", "402", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "419", "42", "420", "421", "422", "423", "424", "426", "428", "429", "43", "431", "432", "433", "434", "435", "436", "437", "438", "439"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
