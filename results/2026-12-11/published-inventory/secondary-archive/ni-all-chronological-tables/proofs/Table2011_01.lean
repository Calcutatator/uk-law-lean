import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"135", "Social S…", false, ["Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"136", "Housing …", false, ["Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"137", "Educatio…", false, []⟩,
  ⟨"138", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"139", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"14", "Insolven…", false, []⟩,
  ⟨"140", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"141", "Land Reg…", false, []⟩,
  ⟨"142", "Presbyte…", false, []⟩,
  ⟨"143", "Presbyte…", false, []⟩,
  ⟨"144", "Clearway…", false, ["Art. 3 a…"]⟩,
  ⟨"145", "One-Way …", false, []⟩,
  ⟨"146", "Traffic …", false, ["Art. 3 a…"]⟩,
  ⟨"147", "Prohibit…", false, []⟩,
  ⟨"148", "Prohibit…", false, []⟩,
  ⟨"149", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"15", "Debt Rel…", false, ["Reg. 8 a…"]⟩,
  ⟨"150", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"151", "Insolven…", false, []⟩,
  ⟨"152", "Legal Ai…", false, []⟩,
  ⟨"153", "Misuse o…", false, ["Sch. 1 a…", "Sch. 2 a…", "Sch. 4 a…"]⟩,
  ⟨"154", "Misuse o…", false, []⟩,
  ⟨"155", "Gas & El…", false, ["Reg. 7 r…", "Reg. 8 r…", "Reg. 10A…", "Reg. 31 …", "Reg. 91 …", "Reg. 92 …"]⟩,
  ⟨"156", "Sex Disc…", false, []⟩,
  ⟨"157", "Cross Bo…", false, ["- rev. wit…"]⟩,
  ⟨"158", "Land Reg…", false, []⟩,
  ⟨"159", "Employme…", false, []⟩,
  ⟨"16", "Rates (A…", false, []⟩,
  ⟨"160", "Code of …", false, []⟩,
  ⟨"161", "Industri…", false, ["- rev. 202…"]⟩,
  ⟨"162", "Fair Emp…", false, ["- rev. 202…"]⟩,
  ⟨"163", "Transfer…", false, []⟩,
  ⟨"164", "Health a…", false, []⟩,
  ⟨"165", "Regulati…", false, []⟩,
  ⟨"166", "NI Medic…", false, []⟩,
  ⟨"167", "Disabili…", false, []⟩,
  ⟨"168", "Employme…", false, []⟩,
  ⟨"169", "Renewabl…", false, []⟩,
  ⟨"17", "Regulati…", false, []⟩,
  ⟨"170", "Parking …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
