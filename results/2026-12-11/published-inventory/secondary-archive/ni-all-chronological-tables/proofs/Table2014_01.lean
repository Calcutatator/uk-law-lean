import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"135", "Nicholso…", false, []⟩,
  ⟨"136", "Rowantre…", false, []⟩,
  ⟨"137", "Waste Ma…", false, []⟩,
  ⟨"138", "Child Su…", false, []⟩,
  ⟨"139", "Land Reg…", false, []⟩,
  ⟨"14", "Slievebo…", false, []⟩,
  ⟨"140", "Social S…", false, []⟩,
  ⟨"141", "B162 Dis…", false, []⟩,
  ⟨"142", "Local Go…", false, []⟩,
  ⟨"143", "Business…", false, []⟩,
  ⟨"144", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"145", "U232 Agh…", false, []⟩,
  ⟨"146", "Renewabl…", false, []⟩,
  ⟨"147", "Sulphur …", false, []⟩,
  ⟨"148", "Local Go…", false, []⟩,
  ⟨"149", "Road Rac…", true, []⟩,
  ⟨"15", "Salmon N…", false, ["Reg. 9 a…"]⟩,
  ⟨"150", "Jobseeke…", false, ["Reg. 9 r…", "Reg. 22 …"]⟩,
  ⟨"151", "Foot and…", false, []⟩,
  ⟨"152", "The Atto…", false, []⟩,
  ⟨"153", "Local Go…", false, []⟩,
  ⟨"154", "Optical …", false, []⟩,
  ⟨"155", "Financia…", false, []⟩,
  ⟨"156", "Social S…", false, []⟩,
  ⟨"157", "Road Rac…", true, []⟩,
  ⟨"158", "Misuse o…", false, []⟩,
  ⟨"159", "Misuse o…", false, []⟩,
  ⟨"16", "Salmon D…", false, ["Reg. 4 a…"]⟩,
  ⟨"160", "Waiting …", false, []⟩,
  ⟨"161", "Parking …", false, ["Art. 3 a…", "Sch. am.…"]⟩,
  ⟨"162", "Social S…", false, []⟩,
  ⟨"163", "Police R…", false, ["Reg. 6 a…"]⟩,
  ⟨"164", "Cycle Ro…", false, []⟩,
  ⟨"165", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Smoke Co…", false, []⟩,
  ⟨"167", "Child Su…", false, []⟩,
  ⟨"168", "New Fire…", false, []⟩,
  ⟨"169", "Firefigh…", false, []⟩,
  ⟨"17", "Fisherie…", false, ["Sch. 7 s…"]⟩,
  ⟨"170", "Pharmace…", false, []⟩
]
private def catalogueNumbers : List String := ["135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
