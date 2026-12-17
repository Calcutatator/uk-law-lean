import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"142", "Genetica…", false, []⟩,
  ⟨"143", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"144", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Genetica…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Driving …", true, ["- rev. 200…"]⟩,
  ⟨"147", "Pollutio…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Road Rac…", true, []⟩,
  ⟨"15", "Danesfor…", false, []⟩,
  ⟨"150", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"151", "Access t…", false, []⟩,
  ⟨"152", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"153", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"154", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"155", "Social S…", false, []⟩,
  ⟨"156", "Housing …", false, ["Forms 9 …"]⟩,
  ⟨"157", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"158", "Access t…", false, []⟩,
  ⟨"159", "Access t…", false, []⟩,
  ⟨"16", "Route B8…", false, []⟩,
  ⟨"160", "Health a…", false, ["Reg. 3 r…"]⟩,
  ⟨"161", "Diseases…", false, []⟩,
  ⟨"162", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Willow S…", false, []⟩,
  ⟨"164", "Criminal…", false, []⟩,
  ⟨"165", "Criminal…", false, []⟩,
  ⟨"166", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"167", "Road Rac…", true, []⟩,
  ⟨"168", "Quay Lan…", false, []⟩,
  ⟨"169", "Havelock…", false, []⟩,
  ⟨"17", "Pension …", false, []⟩,
  ⟨"170", "Motor Ve…", false, []⟩,
  ⟨"171", "Temporar…", true, []⟩,
  ⟨"172", "Control …", true, ["- rev. 199…"]⟩,
  ⟨"173", "Control …", false, []⟩,
  ⟨"174", "Material…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Northern…", false, []⟩,
  ⟨"176", "Maternit…", false, ["Regs. 2,…"]⟩,
  ⟨"177", "Temporar…", true, []⟩,
  ⟨"178", "Road Rac…", true, []⟩,
  ⟨"179", "Route A2…", false, []⟩,
  ⟨"18", "Road Tra…", false, []⟩,
  ⟨"180", "Electric…", false, []⟩,
  ⟨"181", "Arable A…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Temporar…", true, []⟩,
  ⟨"183", "Model Sc…", false, []⟩,
  ⟨"184", "Road Rac…", true, []⟩,
  ⟨"185", "Drinking…", true, ["- rev. 199…"]⟩,
  ⟨"186", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"19", "Downshir…", false, []⟩,
  ⟨"190", "Motorway…", true, ["- rev. 199…"]⟩,
  ⟨"191", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩
]
private def catalogueNumbers : List String := ["142", "143", "144", "145", "146", "147", "148", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "164", "165", "166", "17", "170", "172", "173", "174", "175", "176", "18", "180", "181", "185", "186", "187", "188", "189", "190", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
