import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Upper Be…", false, []⟩,
  ⟨"136", "Road Rac…", true, []⟩,
  ⟨"137", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"138", "Credit U…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Social S…", false, []⟩,
  ⟨"14", "Route DR…", false, []⟩,
  ⟨"140", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Industri…", false, []⟩,
  ⟨"142", "Industri…", false, []⟩,
  ⟨"143", "Foyle Ar…", false, []⟩,
  ⟨"144", "Foyle Ar…", false, []⟩,
  ⟨"145", "Foyle Ar…", false, []⟩,
  ⟨"146", "Derry Hi…", false, []⟩,
  ⟨"147", "Route UR…", false, []⟩,
  ⟨"148", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"149", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"15", "Little B…", false, []⟩,
  ⟨"150", "Scallops…", false, []⟩,
  ⟨"151", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"152", "Mineral …", false, ["Reg. 2 r…"]⟩,
  ⟨"153", "Road Rac…", true, []⟩,
  ⟨"154", "General …", true, ["- rev. 199…"]⟩,
  ⟨"155", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"157", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"158", "Housing …", false, []⟩,
  ⟨"159", "Housing …", false, []⟩,
  ⟨"16", "Social S…", false, []⟩,
  ⟨"160", "Family I…", false, []⟩,
  ⟨"161", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"162", "Vehicles…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"164", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"166", "Nursing …", false, ["Reg. 1A …", "Reg. 2 a…"]⟩,
  ⟨"167", "Nursing …", false, []⟩,
  ⟨"168", "Pneumoco…", false, []⟩,
  ⟨"169", "Health a…", false, []⟩,
  ⟨"17", "Control …", false, []⟩,
  ⟨"170", "General …", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

