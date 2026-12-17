import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Motorway…", false, ["Reg. 1 a…", "Reg. 9 s…", "Reg. 14 …", "Sch. 1 s…", "Sch. 2 s…"]⟩,
  ⟨"136", "Ballybol…", false, []⟩,
  ⟨"137", "Extinqui…", false, ["Sch. 2 a…"]⟩,
  ⟨"138", "Waste an…", false, []⟩,
  ⟨"139", "Health a…", false, []⟩,
  ⟨"14", "M2/A26 (…", false, []⟩,
  ⟨"140", "Disabili…", false, []⟩,
  ⟨"141", "Disabili…", false, []⟩,
  ⟨"142", "Health a…", false, []⟩,
  ⟨"143", "Donaghad…", false, ["- rev. wit…"]⟩,
  ⟨"144", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Occupati…", false, []⟩,
  ⟨"146", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"147", "Welform …", false, ["Art. 3 r…"]⟩,
  ⟨"148", "Extinqui…", false, []⟩,
  ⟨"149", "B2 Silve…", false, []⟩,
  ⟨"15", "New NAV …", false, []⟩,
  ⟨"150", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"151", "Bus Lane…", false, []⟩,
  ⟨"152", "Roads (S…", false, ["Sch. 2 a…", "Sch. 3 r…"]⟩,
  ⟨"153", "Valuatio…", false, []⟩,
  ⟨"154", "District…", false, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Court Fu…", false, []⟩,
  ⟨"157", "Road Rac…", true, []⟩,
  ⟨"158", "One-Way …", false, []⟩,
  ⟨"159", "Sex Disc…", false, []⟩,
  ⟨"16", "Jobseeke…", false, []⟩,
  ⟨"160", "Waste Ma…", false, []⟩,
  ⟨"161", "Companie…", false, []⟩,
  ⟨"162", "Road Rac…", true, ["- rev. 200…"]⟩,
  ⟨"163", "Health a…", false, []⟩,
  ⟨"164", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Road Rac…", true, []⟩,
  ⟨"167", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Social S…", false, []⟩,
  ⟨"17", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"170", "Energy P…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 r…", "Reg. 7 i…", "Reg. 8 a…", "Reg. 8A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 25 …", "Reg. 25A…", "Reg. 27A…", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 40 …", "Reg. 42 …", "Reg. 43 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

