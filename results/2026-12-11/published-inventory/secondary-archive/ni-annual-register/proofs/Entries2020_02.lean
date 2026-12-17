import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Parking …", false, []⟩,
  ⟨"172", "Parking …", false, []⟩,
  ⟨"173", "Roads (S…", false, []⟩,
  ⟨"174", "Parking …", false, ["Sch. 2 a…"]⟩,
  ⟨"175", "Parking …", false, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Ormeau R…", false, []⟩,
  ⟨"178", "Employme…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"179", "Health P…", false, ["Reg. 3 r…"]⟩,
  ⟨"18", "Withdraw…", false, []⟩,
  ⟨"180", "A29 New …", false, []⟩,
  ⟨"181", "Whitla S…", false, []⟩,
  ⟨"182", "Railway …", false, []⟩,
  ⟨"183", "Back Str…", false, []⟩,
  ⟨"184", "Footpath…", false, []⟩,
  ⟨"185", "Health P…", false, []⟩,
  ⟨"186", "Statutor…", false, []⟩,
  ⟨"187", "Health P…", false, []⟩,
  ⟨"188", "Motor Ve…", false, []⟩,
  ⟨"189", "Health P…", false, []⟩,
  ⟨"19", "Provisio…", false, []⟩,
  ⟨"190", "Taxi Lic…", false, []⟩,
  ⟨"191", "Agricult…", false, []⟩,
  ⟨"192", "Private …", false, []⟩,
  ⟨"193", "Health P…", false, []⟩,
  ⟨"194", "Health P…", false, []⟩,
  ⟨"195", "Health P…", false, []⟩,
  ⟨"196", "Goods Ve…", false, []⟩,
  ⟨"197", "Motor Ve…", false, []⟩,
  ⟨"198", "Health P…", false, []⟩,
  ⟨"199", "Corporat…", false, []⟩,
  ⟨"2", "Industri…", false, []⟩,
  ⟨"20", "Sea Fish…", false, []⟩,
  ⟨"200", "Health P…", false, []⟩,
  ⟨"201", "Rates (C…", false, []⟩,
  ⟨"202", "Health P…", false, []⟩,
  ⟨"203", "Health P…", false, []⟩,
  ⟨"204", "Health P…", false, []⟩,
  ⟨"205", "Motorway…", false, []⟩,
  ⟨"206", "Coolshin…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

