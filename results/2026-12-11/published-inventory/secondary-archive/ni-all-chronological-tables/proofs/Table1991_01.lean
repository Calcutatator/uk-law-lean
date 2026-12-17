import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"142", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"144", "Vehicles…", false, ["Regs. 3,…"]⟩,
  ⟨"145", "Taxis (O…", false, []⟩,
  ⟨"146", "Road Fre…", false, []⟩,
  ⟨"147", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Control …", false, []⟩,
  ⟨"149", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"15", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Circular…", false, []⟩,
  ⟨"151", "Milk (Am…", true, ["- rev. 199…"]⟩,
  ⟨"152", "Road Rac…", true, []⟩,
  ⟨"153", "Companie…", false, []⟩,
  ⟨"154", "Companie…", false, []⟩,
  ⟨"155", "Companie…", false, []⟩,
  ⟨"156", "Insider …", false, []⟩,
  ⟨"157", "Apple Or…", false, ["- rev. wit…"]⟩,
  ⟨"158", "Slaughte…", false, []⟩,
  ⟨"159", "Meat Shi…", false, []⟩,
  ⟨"16", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"160", "Innis Pa…", false, []⟩,
  ⟨"161", "Laragh R…", false, []⟩,
  ⟨"162", "Planning…", false, []⟩,
  ⟨"163", "Alton Co…", false, []⟩,
  ⟨"164", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"165", "Gosselin…", false, []⟩,
  ⟨"166", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"167", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"168", "Police A…", false, ["Reg. 5 a…"]⟩,
  ⟨"169", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"17", "Industri…", false, []⟩,
  ⟨"170", "Income S…", false, ["Reg. 3 r…"]⟩,
  ⟨"171", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"172", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"173", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"174", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"175", "Food Saf…", false, []⟩,
  ⟨"176", "Housing …", false, []⟩,
  ⟨"177", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"178", "Temporar…", true, []⟩,
  ⟨"179", "Temporar…", true, []⟩,
  ⟨"18", "Seymour …", false, []⟩,
  ⟨"180", "Temporar…", true, []⟩,
  ⟨"181", "Temporar…", true, []⟩,
  ⟨"182", "Temporar…", true, []⟩,
  ⟨"183", "Old Rout…", false, []⟩,
  ⟨"184", "Ormeau A…", false, []⟩,
  ⟨"185", "Back Str…", false, []⟩,
  ⟨"186", "Route A8…", false, []⟩,
  ⟨"187", "Companie…", true, ["- rev. SI …"]⟩,
  ⟨"188", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Social S…", false, []⟩,
  ⟨"19", "Local Go…", false, ["Pt. II r…"]⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Students…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "151", "153", "154", "155", "156", "157", "158", "159", "16", "162", "163", "164", "166", "167", "168", "169", "17", "170", "172", "173", "174", "175", "176", "177", "18", "187", "188", "189", "19", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
