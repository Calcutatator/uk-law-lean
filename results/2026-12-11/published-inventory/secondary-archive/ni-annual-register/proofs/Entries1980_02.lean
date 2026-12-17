import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Social S…", false, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Road Fre…", false, []⟩,
  ⟨"174", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"175", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"178", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"179", "Not prin…", true, []⟩,
  ⟨"18", "Child Be…", false, ["- rev. 198…"]⟩,
  ⟨"180", "Industri…", false, []⟩,
  ⟨"181", "Not prin…", true, []⟩,
  ⟨"182", "Not prin…", true, []⟩,
  ⟨"183", "Not prin…", true, []⟩,
  ⟨"184", "Not prin…", true, []⟩,
  ⟨"185", "Not prin…", true, []⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Educatio…", false, ["Am. - 19…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Payment …", false, []⟩,
  ⟨"190", "Police C…", false, ["Am. - 19…", "Reg. 13 …", "Reg. 17 …", "Reg. 18 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Not prin…", true, []⟩,
  ⟨"194", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"195", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Foyle Br…", false, []⟩,
  ⟨"197", "Industri…", false, []⟩,
  ⟨"198", "Pharmace…", true, ["- rev. 198…"]⟩,
  ⟨"199", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"20", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Road Hau…", true, ["- rev. w.e…"]⟩,
  ⟨"201", "Road Hau…", true, ["- rev. w.e…"]⟩,
  ⟨"202", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"203", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"206", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .noClassifiedEnding, .local] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

