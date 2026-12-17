import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Social S…", false, []⟩,
  ⟨"136", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"137", "Road Rac…", true, []⟩,
  ⟨"138", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"139", "Children…", false, []⟩,
  ⟨"14", "One -Way…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Equality…", false, []⟩,
  ⟨"141", "Road Rac…", true, []⟩,
  ⟨"142", "Pensions…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"143", "Pensions…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 9 a…"]⟩,
  ⟨"144", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…"]⟩,
  ⟨"145", "Pension …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …"]⟩,
  ⟨"146", "Pension …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 32 …", "Reg. 35 …", "Sch. add…"]⟩,
  ⟨"147", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"148", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"149", "Public S…", false, []⟩,
  ⟨"15", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"150", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"151", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"152", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"153", "Road Rac…", true, []⟩,
  ⟨"154", "Road Rac…", true, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Off - St…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Razor Sh…", false, []⟩,
  ⟨"158", "Undersiz…", false, []⟩,
  ⟨"159", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"16", "Traffic …", false, []⟩,
  ⟨"160", "Local Go…", false, []⟩,
  ⟨"161", "Motor Cy…", false, ["Regs. 1,…"]⟩,
  ⟨"162", "Medicine…", false, []⟩,
  ⟨"163", "Medicine…", false, []⟩,
  ⟨"164", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Land Reg…", false, []⟩,
  ⟨"166", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Land Reg…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Census O…", false, []⟩,
  ⟨"169", "Road Veh…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 21 …", "Reg. 23 …", "Reg. 23A…", "Reg. 26 …", "Reg. 27 …", "Reg. 27A…", "Reg. 30 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 7 a…", "Sch. 10 …", "Sch. 14 …", "Sch. 15 …", "Sch. 17 …", "Sch. 18 …", "Sch. 19 …", "Sch. 21 …", "Sch. 22 …", "Sch. 24A…"]⟩,
  ⟨"17", "One - Wa…", false, []⟩,
  ⟨"170", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

