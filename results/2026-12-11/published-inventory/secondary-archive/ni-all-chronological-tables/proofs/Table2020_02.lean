import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"206", "Coolshin…", false, []⟩,
  ⟨"207", "Llewelly…", false, []⟩,
  ⟨"208", "Planning…", false, []⟩,
  ⟨"209", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"21", "Sea Fish…", false, []⟩,
  ⟨"210", "Health P…", false, []⟩,
  ⟨"211", "Corporat…", false, []⟩,
  ⟨"212", "Health P…", false, []⟩
]
private def catalogueNumbers : List String := ["177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
