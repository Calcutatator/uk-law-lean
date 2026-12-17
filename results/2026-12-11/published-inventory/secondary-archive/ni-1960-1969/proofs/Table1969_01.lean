import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "Road Fre…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Pigs Mar…", false, []⟩,
  ⟨"152", "Housing …", true, ["- spent"]⟩,
  ⟨"153", "Roads (S…", false, ["Am.- 197…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"154", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"157", "Teachers…", false, []⟩,
  ⟨"158", "District…", true, ["- spent"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Criminal…", false, []⟩,
  ⟨"160", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"161", "Pensions…", false, []⟩,
  ⟨"162", "Pensions…", false, []⟩,
  ⟨"163", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"164", "Injury W…", false, ["Am.- 197…"]⟩,
  ⟨"165", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"166", "Poisons …", true, ["- spent"]⟩,
  ⟨"167", "Poisons …", true, ["- rev. 197…"]⟩,
  ⟨"168", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Local", true, []⟩,
  ⟨"17", "Criminal…", false, []⟩,
  ⟨"170", "Increase…", false, []⟩,
  ⟨"171", "Parliame…", false, []⟩,
  ⟨"172", "Motor Ve…", false, []⟩,
  ⟨"173", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Selectiv…", true, ["- spent"]⟩,
  ⟨"175", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"176", "Premium …", true, ["- rev. 197…"]⟩,
  ⟨"177", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"178", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"179", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"18", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"180", "Removal …", false, []⟩,
  ⟨"181", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"184", "Ulster S…", false, []⟩,
  ⟨"185", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"186", "NI Railw…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Rainbow …", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["150", "151", "152", "153", "154", "155", "156", "157", "158", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
