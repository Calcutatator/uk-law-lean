import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "General …", true, ["- rev. 200…"]⟩,
  ⟨"136", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"137", "Welfare …", false, []⟩,
  ⟨"138", "Occupati…", false, []⟩,
  ⟨"139", "Welfare …", false, []⟩,
  ⟨"14", "Trunk Ro…", false, []⟩,
  ⟨"140", "Police (…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Sch. 1 r…", "Sch. 3 a…"]⟩,
  ⟨"141", "Child Su…", false, []⟩,
  ⟨"142", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"143", "Governme…", false, []⟩,
  ⟨"144", "Lobster …", false, []⟩,
  ⟨"145", "Assistan…", false, []⟩,
  ⟨"146", "Motor Cy…", false, []⟩,
  ⟨"147", "Motor Cy…", false, []⟩,
  ⟨"148", "Social S…", false, []⟩,
  ⟨"149", "Teacher'…", false, []⟩,
  ⟨"15", "Child Su…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 5 a…", "Reg. 5 r…"]⟩,
  ⟨"150", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"151", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …"]⟩,
  ⟨"152", "Social S…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 2B …", "Reg. 2ZA…", "Reg. 2ZB…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 27B…"]⟩,
  ⟨"153", "Companie…", false, []⟩,
  ⟨"154", "Communit…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…"]⟩,
  ⟨"155", "Fresh Me…", true, ["- rev. 201…"]⟩,
  ⟨"156", "Social S…", false, []⟩,
  ⟨"157", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"158", "Foyle Ar…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Sch. 1 s…", "Sch. 2 s…", "Sch. 2A …"]⟩,
  ⟨"159", "Foyle Ar…", false, ["Reg. 5 a…"]⟩,
  ⟨"16", "Child Su…", false, ["Rev. wit…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"160", "Foyle Ar…", false, []⟩,
  ⟨"161", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"162", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"163", "Disabili…", false, []⟩,
  ⟨"164", "Street T…", false, []⟩,
  ⟨"165", "Street T…", false, []⟩,
  ⟨"166", "Street T…", false, []⟩,
  ⟨"167", "General …", true, ["- rev. 200…"]⟩,
  ⟨"168", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"169", "Disabili…", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"17", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"170", "Motor Ve…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

