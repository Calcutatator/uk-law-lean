import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"18", "Reductio…", true, ["- spent"]⟩,
  ⟨"180", "NI Railw…", true, ["- rev. 201…"]⟩,
  ⟨"181", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"182", "Milk Rec…", true, ["- spent"]⟩,
  ⟨"183", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"184", "Redundan…", true, ["- spent"]⟩,
  ⟨"185", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"186", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Game Pre…", true, ["- expired"]⟩,
  ⟨"188", "Foot and…", true, ["- spent"]⟩,
  ⟨"189", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Dangerou…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"191", "Ulster S…", false, []⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Control …", false, ["- rev. 197…"]⟩,
  ⟨"196", "Family A…", false, ["Am.- 196…"]⟩,
  ⟨"197", "Silage P…", true, ["- expired"]⟩,
  ⟨"198", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Road Tra…", false, []⟩,
  ⟨"20", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"206", "Local", true, []⟩,
  ⟨"207", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Control …", true, ["- spent"]⟩,
  ⟨"21", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"210", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Local", true, []⟩,
  ⟨"213", "County C…", true, ["- spent"]⟩,
  ⟨"214", "Teachers…", true, ["- spent"]⟩,
  ⟨"215", "Game Pre…", true, ["- expired"]⟩,
  ⟨"216", "Road Tra…", true, ["- rev. SI …"]⟩,
  ⟨"217", "Skimmed …", true, ["- rev. 197…"]⟩,
  ⟨"218", "Criminal…", false, ["Am.- 197…", "Rule 2 a…", "Rules 3 …", "Rule 5 a…", "Rule 7 a…", "Rule 7 r…", "Rules 7A…", "Rule 20A…", "Rule 20B…", "Rule 20C…", "Rule 20D…", "Rule 20F…", "Rule 21 …", "Rules 22…", "Rule 24 …", "Rule 30 …", "Rule 32 …", "Rule 33 …", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"219", "Cattle H…", true, ["- spent"]⟩,
  ⟨"22", "Redundan…", true, ["- spent"]⟩,
  ⟨"220", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"221", "Catering…", true, ["- rev. 197…"]⟩,
  ⟨"222", "Catering…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Northern…", true, ["- expired"]⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Roads (S…", false, ["Sch. 2 a…"]⟩,
  ⟨"226", "Local", true, []⟩,
  ⟨"227", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Reports …", true, ["- rev. 201…"]⟩,
  ⟨"229", "Hoists a…", false, ["- rev. wit…"]⟩,
  ⟨"23", "Newtowna…", true, ["- spent"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Industri…", false, []⟩,
  ⟨"232", "Alkali, …", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["18", "180", "181", "182", "183", "184", "185", "186", "188", "189", "19", "191", "195", "196", "198", "2", "20", "202", "205", "209", "21", "210", "211", "213", "214", "216", "217", "218", "219", "22", "220", "221", "222", "225", "227", "228", "229", "23", "231", "232"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
