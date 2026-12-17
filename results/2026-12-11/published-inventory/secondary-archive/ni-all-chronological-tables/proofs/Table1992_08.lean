import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"47", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"470", "Social F…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"471", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"472", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"473", "Marketin…", false, []⟩,
  ⟨"474", "Intensiv…", false, []⟩,
  ⟨"475", "Medicine…", false, []⟩,
  ⟨"476", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"477", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"478", "County C…", false, []⟩,
  ⟨"479", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"48", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"480", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"481", "Social S…", false, ["Reg 2 re…", "Reg 3 re…"]⟩,
  ⟨"482", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"483", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"484", "Non-auto…", true, ["- rev. 200…"]⟩,
  ⟨"485", "Weights …", true, ["- rev. 201…"]⟩,
  ⟨"486", "Weights …", false, []⟩,
  ⟨"487", "Weights …", false, []⟩,
  ⟨"488", "Weights …", false, []⟩,
  ⟨"489", "Route C1…", false, []⟩,
  ⟨"49", "Queenswa…", false, []⟩,
  ⟨"490", "Belfast …", true, ["- rev. 200…"]⟩,
  ⟨"491", "Craigavo…", true, ["- rev. 200…"]⟩,
  ⟨"492", "Green Pa…", true, ["- rev. 200…"]⟩,
  ⟨"493", "Eastern …", true, ["- rev. 199…"]⟩,
  ⟨"494", "Ulster, …", true, ["- rev. 199…"]⟩,
  ⟨"495", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"496", "Back Str…", false, []⟩,
  ⟨"497", "Route A2…", false, []⟩,
  ⟨"498", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"499", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"5", "Brookval…", false, []⟩,
  ⟨"50", "Cairn Ga…", false, []⟩,
  ⟨"500", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"501", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"502", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"503", "Companie…", false, []⟩,
  ⟨"504", "Institut…", false, []⟩,
  ⟨"505", "Further …", false, ["Reg. 16 …", "Reg. 17 …", "Reg. 23 …", "Sch. 1 a…"]⟩,
  ⟨"506", "Occupati…", false, []⟩,
  ⟨"507", "Educatio…", false, []⟩,
  ⟨"508", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"509", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Former R…", false, []⟩,
  ⟨"510", "Medicine…", false, []⟩,
  ⟨"511", "Medicine…", false, []⟩,
  ⟨"512", "Medicine…", false, []⟩,
  ⟨"513", "Health a…", false, ["Reg. 5 s…", "Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"514", "Child Be…", false, []⟩
]
private def catalogueNumbers : List String := ["47", "470", "471", "472", "473", "474", "476", "477", "478", "479", "48", "480", "481", "482", "483", "484", "485", "486", "487", "488", "490", "491", "492", "493", "494", "495", "498", "499", "500", "501", "502", "503", "504", "505", "506", "507", "508", "509", "513", "514"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
