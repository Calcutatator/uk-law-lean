import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"15", "Roads (S…", true, ["- rev. 199…"]⟩,
  ⟨"150", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"151", "Restrict…", false, []⟩,
  ⟨"152", "One-Way …", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"153", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"154", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Level Cr…", false, []⟩,
  ⟨"157", "One-Way …", true, ["- rev.1986…"]⟩,
  ⟨"158", "One-Way …", false, ["Sch. am.…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Roads (S…", true, ["- rev. 199…"]⟩,
  ⟨"160", "Gas (Met…", false, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"163", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"164", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"165", "Not prin…", true, []⟩,
  ⟨"166", "Not prin…", true, []⟩,
  ⟨"167", "Not prin…", true, []⟩,
  ⟨"168", "Not prin…", true, []⟩,
  ⟨"169", "Young Of…", true, ["- rev. 199…"]⟩,
  ⟨"17", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"170", "Prison R…", true, ["- rev. 199…"]⟩,
  ⟨"171", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"172", "One-Way …", false, ["Sch. 2 a…"]⟩,
  ⟨"173", "Not prin…", true, []⟩,
  ⟨"174", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Forestry…", false, []⟩,
  ⟨"177", "Secondar…", false, []⟩,
  ⟨"178", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"181", "Local", true, []⟩,
  ⟨"182", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"183", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"184", "Erucic A…", true, ["- rev. 201…"]⟩,
  ⟨"185", "Health a…", true, ["- rev. 201…"]⟩,
  ⟨"186", "Industri…", false, []⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Sheep Re…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"192", "Under-Sh…", false, ["Sch. 1 r…"]⟩,
  ⟨"193", "Sea-Fish…", false, []⟩,
  ⟨"194", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"195", "Clothing…", false, []⟩,
  ⟨"196", "Secondar…", false, []⟩,
  ⟨"197", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Eel Fish…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "16", "160", "162", "163", "164", "169", "17", "170", "171", "172", "174", "176", "177", "178", "18", "180", "182", "183", "184", "185", "186", "190", "191", "192", "193", "194", "195", "196", "197", "198"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
