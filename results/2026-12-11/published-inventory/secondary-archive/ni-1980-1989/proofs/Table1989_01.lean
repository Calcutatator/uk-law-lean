import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"14", "Gweedore…", false, []⟩,
  ⟨"140", "Gaming M…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Gaming M…", true, []⟩,
  ⟨"142", "Gaming M…", true, []⟩,
  ⟨"143", "Not prin…", true, []⟩,
  ⟨"144", "Judicial…", false, ["- rev. wit…"]⟩,
  ⟨"145", "‘Pelican…", true, ["- rev. 200…"]⟩,
  ⟨"146", "Upper Ne…", false, []⟩,
  ⟨"147", "Willowba…", false, []⟩,
  ⟨"148", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Shore Cr…", false, []⟩,
  ⟨"150", "Roads (T…", false, []⟩,
  ⟨"151", "Housing …", false, []⟩,
  ⟨"152", "Preserva…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Royal Ul…", false, []⟩,
  ⟨"154", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Industri…", false, []⟩,
  ⟨"156", "Industri…", false, []⟩,
  ⟨"157", "Industri…", false, []⟩,
  ⟨"158", "Births, …", true, ["- rev. 199…"]⟩,
  ⟨"159", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"16", "Dunbar S…", false, []⟩,
  ⟨"160", "Royal Ul…", false, []⟩,
  ⟨"161", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"162", "Regulati…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"164", "Weights …", false, ["Art. 1 a…", "Art. 2 a…", "Art. 3 a…", "Art. 3A …", "Art. 4 r…", "Art. 5 a…", "Art. 5A …", "Art. 6 a…", "Art. 7 a…", "Sch. 1 a…", "Sch. A1 …"]⟩,
  ⟨"165", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"166", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"167", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"168", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"169", "Measurin…", true, ["- rev. 199…"]⟩,
  ⟨"17", "Springma…", false, []⟩,
  ⟨"170", "One-Way …", false, []⟩,
  ⟨"171", "Lower Ro…", false, []⟩,
  ⟨"172", "Control …", false, []⟩,
  ⟨"173", "Health a…", false, []⟩,
  ⟨"174", "Sheep Sc…", false, []⟩,
  ⟨"175", "Conway S…", false, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "Social S…", false, []⟩,
  ⟨"179", "Former R…", false, []⟩,
  ⟨"18", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"180", "Ashmount…", false, []⟩,
  ⟨"181", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"182", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"183", "Blood Te…", false, []⟩,
  ⟨"184", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"185", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"186", "Extingui…", false, []⟩,
  ⟨"187", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Control …", false, []⟩,
  ⟨"189", "Roads (T…", true, []⟩,
  ⟨"19", "Extingui…", false, []⟩,
  ⟨"190", "Environm…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "144", "145", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "169", "170", "172", "173", "174", "178", "18", "181", "182", "183", "184", "185", "187", "188", "190"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
