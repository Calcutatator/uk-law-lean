import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"142", "Social S…", false, ["Appl. wi…", "Mod. - 1…", "Pt. 2 re…", "Pt. VI h…", "Pt. 8A i…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …"]⟩,
  ⟨"143", "Welfare …", false, []⟩,
  ⟨"144", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Railways…", true, ["- rev. 200…"]⟩,
  ⟨"146", "Income S…", false, ["Regs. 6,…", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 31 …", "Reg. 36 …", "Reg. 37 …"]⟩,
  ⟨"147", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Social S…", false, []⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Back Str…", false, []⟩,
  ⟨"150", "Travelli…", true, ["- rev. 198…"]⟩,
  ⟨"151", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"152", "Grasslan…", false, []⟩,
  ⟨"153", "Income S…", false, []⟩,
  ⟨"154", "Back Str…", false, []⟩,
  ⟨"155", "Old Coac…", false, []⟩,
  ⟨"156", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"157", "Parsley …", false, []⟩,
  ⟨"158", "Road (Te…", true, []⟩,
  ⟨"159", "Road Rac…", true, []⟩,
  ⟨"16", "Hill's A…", false, []⟩,
  ⟨"160", "Local Go…", false, []⟩,
  ⟨"161", "Roads (T…", true, []⟩,
  ⟨"162", "Poisons …", false, []⟩,
  ⟨"163", "Pharmace…", true, ["- rev. 199…"]⟩,
  ⟨"164", "Limeston…", false, []⟩,
  ⟨"165", "The Stra…", false, []⟩,
  ⟨"166", "Institut…", false, []⟩,
  ⟨"167", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"168", "Constanc…", false, []⟩,
  ⟨"169", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"17", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"170", "Road Rac…", true, []⟩,
  ⟨"171", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"172", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Housing …", false, []⟩,
  ⟨"175", "Plant He…", false, ["- rev. 199…"]⟩,
  ⟨"176", "Personal…", false, ["Reg. 3 r…"]⟩,
  ⟨"177", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"178", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Social S…", false, ["Sch. 1 a…"]⟩,
  ⟨"18", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"180", "Public U…", true, ["- rev. 199…"]⟩,
  ⟨"181", "Industri…", false, []⟩,
  ⟨"182", "Industri…", false, []⟩,
  ⟨"183", "Borough …", false, []⟩,
  ⟨"184", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Firemens…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Housing …", false, []⟩,
  ⟨"187", "Foyle Ar…", false, []⟩,
  ⟨"188", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"189", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"19", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"190", "Motor Ve…", false, []⟩
]
private def catalogueNumbers : List String := ["142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "156", "157", "160", "162", "163", "167", "169", "17", "171", "172", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "184", "185", "186", "187", "188", "189", "19", "190"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
