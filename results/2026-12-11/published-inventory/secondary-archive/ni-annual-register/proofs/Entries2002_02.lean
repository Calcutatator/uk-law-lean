import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "General …", false, []⟩,
  ⟨"172", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"173", "Bus Lane…", false, ["Sch. 1 r…", "Sch. 1 a…"]⟩,
  ⟨"174", "Bus Lane…", false, []⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"178", "Bus Lane…", true, ["- rev. 202…"]⟩,
  ⟨"179", "Police (…", true, ["- rev. 200…"]⟩,
  ⟨"18", "Park Str…", false, []⟩,
  ⟨"180", "Health a…", false, []⟩,
  ⟨"181", "Health a…", false, []⟩,
  ⟨"182", "Local Go…", false, []⟩,
  ⟨"183", "Regulati…", false, []⟩,
  ⟨"184", "Road Rac…", true, []⟩,
  ⟨"185", "Waste an…", false, []⟩,
  ⟨"186", "Musgrave…", false, []⟩,
  ⟨"187", "Monree R…", false, []⟩,
  ⟨"188", "Victoria…", false, []⟩,
  ⟨"189", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"19", "Cycle Tr…", false, []⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Control …", false, []⟩,
  ⟨"192", "Knockano…", false, []⟩,
  ⟨"193", "Steam Mi…", false, []⟩,
  ⟨"194", "Meetingh…", false, []⟩,
  ⟨"195", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"196", "Athol St…", false, []⟩,
  ⟨"197", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"198", "Road Rac…", true, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "General …", false, []⟩,
  ⟨"20", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"201", "On-Stree…", false, []⟩,
  ⟨"202", "Rules of…", false, []⟩,
  ⟨"203", "Income S…", false, []⟩,
  ⟨"204", "Northern…", false, []⟩,
  ⟨"205", "Criminal…", false, []⟩,
  ⟨"206", "Pharmace…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

