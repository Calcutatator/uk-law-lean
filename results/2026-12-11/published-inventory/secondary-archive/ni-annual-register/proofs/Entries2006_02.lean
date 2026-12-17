import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Agricult…", false, []⟩,
  ⟨"172", "Agricult…", false, []⟩,
  ⟨"173", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"174", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Service …", false, ["Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Sch. 1 a…"]⟩,
  ⟨"178", "Social S…", false, []⟩,
  ⟨"179", "Road Rac…", true, []⟩,
  ⟨"18", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"180", "Welfare …", false, []⟩,
  ⟨"181", "Superann…", false, ["Art. 3 r…"]⟩,
  ⟨"182", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"183", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Social S…", false, []⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Seed Pot…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 3 s…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"188", "Superann…", false, []⟩,
  ⟨"189", "Gangmast…", false, ["Reg. 3 a…"]⟩,
  ⟨"19", "Police S…", false, []⟩,
  ⟨"190", "Travelli…", false, []⟩,
  ⟨"191", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"192", "Departme…", false, []⟩,
  ⟨"193", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Road Rac…", true, []⟩,
  ⟨"195", "Medicine…", false, []⟩,
  ⟨"196", "Medicine…", false, []⟩,
  ⟨"197", "Medicine…", false, []⟩,
  ⟨"198", "Loading …", false, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Official…", true, ["- rev. 200…"]⟩,
  ⟨"20", "Personal…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"201", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"202", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"203", "Social S…", false, []⟩,
  ⟨"204", "Quarries…", false, ["Reg. 2 a…"]⟩,
  ⟨"205", "Quarries…", false, ["Reg. 3 a…", "Sch. 2 a…"]⟩,
  ⟨"206", "Labour R…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

