import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"143", "Foyle Ar…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"144", "Not prin…", true, []⟩,
  ⟨"145", "Not prin…", true, []⟩,
  ⟨"146", "One-Way …", false, []⟩,
  ⟨"147", "Prohibit…", false, []⟩,
  ⟨"148", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"149", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"15", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"150", "Judgment…", false, []⟩,
  ⟨"151", "Misuse o…", false, ["- rev. 198…"]⟩,
  ⟨"152", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"153", "Nurses, …", true, ["- rev. 198…"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Health a…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"156", "Probatio…", false, []⟩,
  ⟨"157", "Teachers…", false, []⟩,
  ⟨"158", "Industri…", false, []⟩,
  ⟨"159", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"16", "National…", false, []⟩,
  ⟨"160", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"161", "Pharmace…", true, ["- rev. 198…"]⟩,
  ⟨"162", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"164", "County C…", false, []⟩,
  ⟨"165", "Dogs (19…", false, []⟩,
  ⟨"166", "Sex Disc…", false, []⟩,
  ⟨"167", "Secondar…", false, []⟩,
  ⟨"168", "Not prin…", true, []⟩,
  ⟨"169", "Not prin…", true, []⟩,
  ⟨"17", "Industri…", false, []⟩,
  ⟨"170", "Local", true, []⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Not prin…", true, []⟩,
  ⟨"173", "Not prin…", true, []⟩,
  ⟨"174", "Police C…", false, []⟩,
  ⟨"175", "Herring …", true, ["- spent"]⟩,
  ⟨"176", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"177", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"178", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"179", "Not prin…", true, []⟩,
  ⟨"18", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Not prin…", true, []⟩,
  ⟨"181", "Foyle Ar…", false, []⟩,
  ⟨"182", "General …", true, ["- rev. 199…"]⟩,
  ⟨"183", "Rules of…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Industri…", false, []⟩,
  ⟨"186", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"187", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"189", "Legal Ai…", false, []⟩,
  ⟨"19", "Social S…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["143", "146", "147", "148", "149", "15", "150", "151", "152", "153", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "17", "174", "175", "176", "178", "18", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
