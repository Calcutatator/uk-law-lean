import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"136", "Bovine O…", false, []⟩,
  ⟨"137", "Royal Ul…", false, []⟩,
  ⟨"138", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"139", "Road Tra…", false, []⟩,
  ⟨"14", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"140", "Gordon S…", false, []⟩,
  ⟨"141", "Pig Prod…", true, ["- rev. 199…"]⟩,
  ⟨"142", "Eastern …", false, []⟩,
  ⟨"143", "Northern…", false, ["Art. 3 a…"]⟩,
  ⟨"144", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"147", "Experime…", false, []⟩,
  ⟨"148", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"15", "Apple Or…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Social S…", false, ["Reg. 5 r…", "Reg. 6 r…", "Reg. 9 r…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Regs. 14…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …"]⟩,
  ⟨"151", "County C…", false, ["Rule 2 r…", "Sch. 4 F…", "Sch. 5 r…"]⟩,
  ⟨"152", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"154", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"155", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"156", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"157", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"158", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"159", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"16", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"160", "Road Rac…", true, []⟩,
  ⟨"161", "Road Rac…", true, []⟩,
  ⟨"162", "Child Su…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"163", "Bann Str…", false, []⟩,
  ⟨"164", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Temporar…", true, []⟩,
  ⟨"166", "Temporar…", true, []⟩,
  ⟨"167", "Personal…", false, ["Rules 1,…", "Rule 2 r…", "Rule 15A…"]⟩,
  ⟨"168", "Racing P…", true, ["- rev. 199…"]⟩,
  ⟨"169", "Social S…", false, []⟩,
  ⟨"17", "Litter (…", true, ["- rev. 201…"]⟩,
  ⟨"170", "Temporar…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

