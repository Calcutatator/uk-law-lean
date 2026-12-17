import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Coroners…", false, []⟩,
  ⟨"178", "Small Dw…", false, ["Sch. 2 a…"]⟩,
  ⟨"179", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"18", "Communit…", true, ["- spent"]⟩,
  ⟨"180", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"181", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"182", "Milk and…", false, []⟩,
  ⟨"183", "Industri…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Risk of …", true, ["- rev. 199…"]⟩,
  ⟨"186", "Legal Ad…", false, []⟩,
  ⟨"187", "Legal Ad…", false, []⟩,
  ⟨"188", "Legal Ai…", false, []⟩,
  ⟨"189", "Milk Rec…", true, ["- rev. 198…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Coroners…", false, []⟩,
  ⟨"191", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"192", "Jurors (…", true, ["- rev. 198…"]⟩,
  ⟨"193", "Magistra…", false, []⟩,
  ⟨"194", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"195", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"196", "County C…", false, []⟩,
  ⟨"197", "Local", true, []⟩,
  ⟨"198", "Local", true, []⟩,
  ⟨"199", "Game Pre…", true, ["- expired"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Weights …", true, ["- spent"]⟩,
  ⟨"200", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"202", "Social S…", false, []⟩,
  ⟨"203", "Child Be…", false, []⟩,
  ⟨"204", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"205", "Johne's …", true, ["- rev. SI …"]⟩,
  ⟨"206", "Labellin…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .expired, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

