import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Taxis (D…", false, []⟩,
  ⟨"136", "Road Rac…", true, []⟩,
  ⟨"137", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"138", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Control …", false, []⟩,
  ⟨"14", "Temporar…", true, []⟩,
  ⟨"140", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Genetica…", false, []⟩,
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
  ⟨"170", "Motor Ve…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

