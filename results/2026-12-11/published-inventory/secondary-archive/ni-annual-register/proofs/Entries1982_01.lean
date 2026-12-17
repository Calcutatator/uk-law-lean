import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Not prin…", true, []⟩,
  ⟨"138", "Rules of…", false, []⟩,
  ⟨"139", "Vegetabl…", false, []⟩,
  ⟨"14", "Health S…", false, []⟩,
  ⟨"140", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"141", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"142", "Social S…", false, []⟩,
  ⟨"143", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"144", "Material…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Not prin…", true, []⟩,
  ⟨"146", "Wages Co…", true, ["- rev. 198…"]⟩,
  ⟨"147", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Not prin…", true, []⟩,
  ⟨"149", "Seed Pot…", false, ["- rev. wit…"]⟩,
  ⟨"15", "Roads (S…", true, ["- rev. 199…"]⟩,
  ⟨"150", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"151", "Restrict…", false, []⟩,
  ⟨"152", "One-Way …", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"153", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"154", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Level Cr…", false, []⟩,
  ⟨"157", "One-Way …", true, ["- rev.1986…"]⟩,
  ⟨"158", "One-Way …", false, ["Sch. am.…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Roads (S…", true, ["- rev. 199…"]⟩,
  ⟨"160", "Gas (Met…", false, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"163", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"164", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"165", "Not prin…", true, []⟩,
  ⟨"166", "Not prin…", true, []⟩,
  ⟨"167", "Not prin…", true, []⟩,
  ⟨"168", "Not prin…", true, []⟩,
  ⟨"169", "Young Of…", true, ["- rev. 199…"]⟩,
  ⟨"17", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"170", "Prison R…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

