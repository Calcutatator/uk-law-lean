import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"499", "In-Shore…", false, []⟩,
  ⟨"5", "Foreign …", false, []⟩,
  ⟨"50", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"500", "Control …", false, []⟩,
  ⟨"501", "Control …", false, []⟩,
  ⟨"502", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"503", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"504", "Animal B…", false, ["Reg. 5 a…"]⟩,
  ⟨"505", "Food (Br…", true, ["- rev. 201…"]⟩,
  ⟨"506", "Land Reg…", true, ["- rev. 200…"]⟩,
  ⟨"507", "Federati…", false, []⟩,
  ⟨"508", "Stanley'…", false, []⟩,
  ⟨"509", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"51", "On-Stree…", false, []⟩,
  ⟨"510", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"511", "Legal Ai…", false, []⟩,
  ⟨"512", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"513", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"514", "Legal Ai…", false, []⟩,
  ⟨"515", "Goods Ve…", false, []⟩,
  ⟨"516", "Motor Ve…", false, []⟩,
  ⟨"517", "Motor Ve…", false, []⟩,
  ⟨"518", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"519", "Jam and …", true, ["- rev. 201…"]⟩,
  ⟨"52", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"520", "Fair Emp…", false, ["Reg. 30 …"]⟩,
  ⟨"521", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"522", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"523", "Dundrod …", true, ["- rev. 201…"]⟩,
  ⟨"524", "Foyle Ar…", false, []⟩,
  ⟨"525", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"526", "Legal Ai…", false, []⟩,
  ⟨"527", "Social S…", false, []⟩,
  ⟨"528", "Housing …", false, []⟩,
  ⟨"529", "Infant F…", true, ["- rev. 201…"]⟩,
  ⟨"53", "Child Su…", false, ["Art. 6 s…"]⟩,
  ⟨"530", "Processe…", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 11 …"]⟩,
  ⟨"531", "Street W…", false, []⟩,
  ⟨"532", "Railways…", true, ["- rev. 200…"]⟩,
  ⟨"533", "Packagin…", true, ["- rev. 200…"]⟩,
  ⟨"534", "Game Pre…", false, []⟩,
  ⟨"535", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"536", "Rules of…", false, []⟩,
  ⟨"537", "Motor Ve…", false, []⟩,
  ⟨"538", "Registra…", false, ["Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"539", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"54", "Rules of…", false, []⟩,
  ⟨"540", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"541", "Orchardv…", false, []⟩,
  ⟨"542", "Trunk Ro…", false, []⟩,
  ⟨"543", "Air Qual…", false, []⟩
]
private def catalogueNumbers : List String := ["499", "5", "503", "504", "505", "506", "509", "510", "511", "512", "513", "514", "515", "516", "517", "518", "519", "52", "520", "521", "522", "523", "524", "525", "526", "527", "528", "529", "53", "530", "531", "532", "533", "534", "535", "536", "537", "538", "54", "543"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
