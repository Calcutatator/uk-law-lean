import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Betting …", false, []⟩,
  ⟨"186", "Betting …", true, ["- rev. 200…"]⟩,
  ⟨"187", "Road Tra…", false, []⟩,
  ⟨"188", "Road Tra…", false, []⟩,
  ⟨"189", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"19", "Health a…", false, []⟩,
  ⟨"190", "General …", true, ["- rev. 199…"]⟩,
  ⟨"191", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"192", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"193", "Lotterie…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Lottery …", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"195", "Amusemen…", false, []⟩,
  ⟨"196", "Petroleu…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 3 s…", "Sch. 1 s…", "Sch. 2 a…"]⟩,
  ⟨"197", "Grasslan…", false, []⟩,
  ⟨"198", "Road Rac…", true, []⟩,
  ⟨"199", "Trunk Ro…", false, []⟩,
  ⟨"2", "Animals …", false, []⟩,
  ⟨"20", "Social S…", false, []⟩,
  ⟨"200", "Health a…", false, []⟩,
  ⟨"201", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"202", "Major St…", false, []⟩,
  ⟨"203", "Road Rac…", true, []⟩,
  ⟨"204", "Industri…", false, []⟩,
  ⟨"205", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Teachers…", false, []⟩,
  ⟨"207", "One-Way …", false, []⟩,
  ⟨"208", "Companie…", false, []⟩,
  ⟨"209", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Social S…", false, ["Sch. 2 a…"]⟩,
  ⟨"210", "Little B…", false, []⟩,
  ⟨"211", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Road Rac…", true, []⟩,
  ⟨"214", "Control …", false, []⟩,
  ⟨"215", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"216", "Road Rac…", true, []⟩,
  ⟨"217", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"218", "Communit…", true, ["- rev. 200…"]⟩,
  ⟨"219", "Foyle Ar…", false, []⟩,
  ⟨"22", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"221", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"222", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"223", "Sheep Sc…", false, []⟩,
  ⟨"224", "Clovelly…", false, []⟩,
  ⟨"225", "Milk (Co…", true, ["- rev. SI …"]⟩,
  ⟨"226", "Road Rac…", true, []⟩,
  ⟨"227", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Financia…", false, []⟩,
  ⟨"229", "Milk Reg…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Statutor…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "2", "20", "200", "201", "204", "205", "206", "207", "208", "209", "21", "211", "214", "215", "217", "218", "219", "22", "220", "221", "223", "225", "227", "228", "229", "23"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
