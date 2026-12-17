import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "County C…", false, []⟩,
  ⟨"136", "Legal Ad…", false, []⟩,
  ⟨"137", "Legal Ai…", false, []⟩,
  ⟨"138", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"14", "Corrile …", false, []⟩,
  ⟨"140", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"141", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"142", "Health a…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 10 …", "Reg. 11 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 24 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"143", "Rules of…", false, []⟩,
  ⟨"144", "Route U1…", false, []⟩,
  ⟨"145", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"146", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"147", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Social S…", false, ["Reg. 3 r…", "Reg. 6 r…"]⟩,
  ⟨"149", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"15", "Register…", false, []⟩,
  ⟨"150", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"151", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"152", "Statutor…", false, ["Art. 2 r…"]⟩,
  ⟨"153", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"154", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"155", "Inshore …", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Child Su…", false, []⟩,
  ⟨"158", "General …", true, ["- rev. 199…"]⟩,
  ⟨"159", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"16", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"160", "Moynaver…", false, []⟩,
  ⟨"161", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"162", "Health a…", false, []⟩,
  ⟨"163", "Resident…", false, ["Regs. 2,…"]⟩,
  ⟨"164", "Child Su…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Regs. 4,…", "Reg. 5 r…"]⟩,
  ⟨"165", "Social S…", false, ["Regs. 2,…", "Reg. 4 r…"]⟩,
  ⟨"166", "Temporar…", true, []⟩,
  ⟨"167", "Income S…", false, []⟩,
  ⟨"168", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"169", "Child Be…", false, ["Reg. 2 r…"]⟩,
  ⟨"17", "Church R…", false, []⟩,
  ⟨"170", "Control …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

