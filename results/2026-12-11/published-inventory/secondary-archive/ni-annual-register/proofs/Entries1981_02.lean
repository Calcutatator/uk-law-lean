import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"174", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"175", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"176", "Industri…", false, []⟩,
  ⟨"177", "Industri…", false, []⟩,
  ⟨"178", "Police C…", false, []⟩,
  ⟨"179", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"18", "Milk Aid…", true, ["- spent"]⟩,
  ⟨"180", "Not prin…", true, []⟩,
  ⟨"181", "Not prin…", true, []⟩,
  ⟨"182", "Medicine…", false, []⟩,
  ⟨"183", "Agricult…", false, []⟩,
  ⟨"184", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"185", "Divorce …", true, ["- rev. 199…"]⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"188", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"19", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Road Hau…", true, ["- rev. Roa…"]⟩,
  ⟨"191", "Antioxid…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Solvents…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Miscella…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"195", "Matrimon…", false, ["- rev. wit…"]⟩,
  ⟨"196", "Matrimon…", false, ["Rule 9 s…"]⟩,
  ⟨"197", "Not prin…", true, []⟩,
  ⟨"198", "Not prin…", true, []⟩,
  ⟨"199", "European…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Road Tra…", false, ["Reg. 2 s…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 r…"]⟩,
  ⟨"20", "Statutor…", false, []⟩,
  ⟨"200", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Not prin…", true, []⟩,
  ⟨"202", "Not prin…", true, []⟩,
  ⟨"203", "Local", true, []⟩,
  ⟨"204", "Prohibit…", false, []⟩,
  ⟨"205", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"206", "Weights …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

