import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"160", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"161", "Old Rout…", false, []⟩,
  ⟨"162", "European…", false, []⟩,
  ⟨"163", "Companie…", false, ["Arrangem…", "Rules 7,…", "Rule 181…", "Rule 187…", "Appendix…"]⟩,
  ⟨"164", "Companie…", false, []⟩,
  ⟨"165", "Companie…", false, []⟩,
  ⟨"166", "Road Rac…", true, ["- expired"]⟩,
  ⟨"167", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"168", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"169", "Tower St…", false, []⟩,
  ⟨"17", "Misuse o…", false, []⟩,
  ⟨"170", "Foyle Ar…", false, []⟩,
  ⟨"171", "Foyle Ar…", false, []⟩,
  ⟨"172", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"173", "Medicine…", false, []⟩,
  ⟨"174", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 23 …", "Reg. 26 …"]⟩,
  ⟨"175", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"176", "Caroline…", false, []⟩,
  ⟨"177", "Notifica…", true, ["- rev. 201…"]⟩,
  ⟨"178", "Industri…", false, []⟩,
  ⟨"179", "Industri…", false, []⟩,
  ⟨"18", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Judgment…", false, []⟩,
  ⟨"181", "Judgment…", false, []⟩,
  ⟨"182", "Judgment…", false, []⟩,
  ⟨"183", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Industri…", false, []⟩,
  ⟨"186", "Industri…", false, []⟩,
  ⟨"187", "Industri…", false, []⟩,
  ⟨"188", "Measurin…", false, ["Reg. 2 a…", "Reg. 7A …", "Reg. 7 T…", "Reg. 14 …"]⟩,
  ⟨"189", "Rules of…", false, []⟩,
  ⟨"19", "Route No…", false, []⟩,
  ⟨"190", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Industri…", true, ["- rev. SI …"]⟩,
  ⟨"192", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"193", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"194", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"195", "Back Str…", false, []⟩,
  ⟨"196", "Conway S…", false, []⟩,
  ⟨"197", "Chief St…", false, []⟩,
  ⟨"198", "Back Str…", false, []⟩,
  ⟨"199", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "Route No…", false, []⟩,
  ⟨"200", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"201", "Route UR…", false, []⟩,
  ⟨"202", "Bush Roa…", false, []⟩,
  ⟨"203", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Departme…", false, []⟩,
  ⟨"205", "Asbestos…", false, ["- rev. wit…"]⟩,
  ⟨"206", "Road Rac…", true, []⟩,
  ⟨"207", "Road Rac…", true, []⟩,
  ⟨"208", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"209", "Local Go…", false, []⟩,
  ⟨"21", "Derryclo…", false, []⟩,
  ⟨"210", "Medicine…", false, []⟩,
  ⟨"211", "Mullagha…", false, []⟩,
  ⟨"212", "Water (T…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Spelga D…", false, []⟩,
  ⟨"214", "Killyfad…", false, []⟩,
  ⟨"215", "Prohibit…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["160", "162", "163", "164", "165", "167", "168", "17", "170", "171", "172", "174", "175", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "199", "2", "203", "204", "205", "208", "209", "215"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
