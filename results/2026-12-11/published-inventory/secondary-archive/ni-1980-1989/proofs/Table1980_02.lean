import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"217", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"218", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"219", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Readymad…", true, ["- rev. w.e…"]⟩,
  ⟨"220", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Not prin…", true, []⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "College …", true, ["- rev. 198…"]⟩,
  ⟨"224", "Magistra…", false, ["Rules 4,…", "Rule 8A …", "Rule 12 …", "Sch. 1 a…"]⟩,
  ⟨"225", "Magistra…", false, ["Rule 6 a…", "Rule 9 a…", "Rule 12 …"]⟩,
  ⟨"226", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"227", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Local", true, []⟩,
  ⟨"23", "District…", false, []⟩,
  ⟨"230", "Census O…", false, []⟩,
  ⟨"231", "Local", true, []⟩,
  ⟨"232", "Local", true, []⟩,
  ⟨"233", "Local", true, []⟩,
  ⟨"234", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"235", "Local", true, []⟩,
  ⟨"236", "Legal Ad…", true, ["- rev. SI …"]⟩,
  ⟨"237", "Local", true, []⟩,
  ⟨"238", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"239", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"24", "Barnacle…", true, ["- expired"]⟩,
  ⟨"240", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Dressmak…", true, ["- rev. w.e…"]⟩,
  ⟨"242", "Local", true, []⟩,
  ⟨"243", "Local", true, []⟩,
  ⟨"244", "Milk and…", false, []⟩,
  ⟨"245", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Local", true, []⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Local", true, []⟩,
  ⟨"249", "Local", true, []⟩,
  ⟨"25", "Shirtmak…", true, ["- rev. w.e…"]⟩,
  ⟨"250", "Game Bir…", true, ["- expired"]⟩,
  ⟨"251", "Eggs (Fe…", true, ["- spent"]⟩,
  ⟨"252", "Poultry …", false, []⟩,
  ⟨"253", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"254", "Maintena…", true, ["- rev. 198…"]⟩,
  ⟨"255", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"256", "Herring …", false, ["Am. - 19…"]⟩,
  ⟨"257", "Blood Te…", false, []⟩,
  ⟨"258", "Social S…", true, ["- spent"]⟩,
  ⟨"259", "Cysticer…", true, ["- spent"]⟩,
  ⟨"26", "Baking W…", true, ["- rev. Bak…"]⟩,
  ⟨"260", "Family I…", false, []⟩,
  ⟨"261", "Child Be…", false, ["Reg. 5 r…"]⟩,
  ⟨"262", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Price Ma…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"265", "Local Go…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["217", "218", "219", "22", "220", "223", "224", "225", "226", "227", "228", "23", "230", "234", "236", "238", "239", "24", "240", "241", "244", "245", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
