import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"213", "Health P…", false, []⟩,
  ⟨"214", "Corporat…", false, []⟩,
  ⟨"215", "Health P…", false, ["Reg. 3 a…", "Sch. am.…"]⟩,
  ⟨"216", "Health P…", false, []⟩,
  ⟨"217", "Employme…", false, []⟩,
  ⟨"218", "Planning…", false, []⟩,
  ⟨"219", "Ornament…", false, []⟩,
  ⟨"22", "Common A…", false, []⟩,
  ⟨"220", "Health P…", false, []⟩,
  ⟨"221", "Financia…", false, []⟩,
  ⟨"222", "Carriage…", false, []⟩,
  ⟨"223", "Health P…", false, []⟩,
  ⟨"224", "Health P…", false, []⟩,
  ⟨"225", "Health P…", false, []⟩,
  ⟨"226", "Universa…", false, []⟩,
  ⟨"227", "Social S…", false, []⟩,
  ⟨"228", "Health P…", false, []⟩,
  ⟨"229", "Historic…", false, []⟩,
  ⟨"23", "Public H…", true, ["- rev. 202…"]⟩,
  ⟨"230", "Financia…", false, ["Sch. am.…"]⟩,
  ⟨"231", "Licensin…", false, []⟩,
  ⟨"232", "Health P…", false, []⟩,
  ⟨"233", "Health P…", false, []⟩,
  ⟨"234", "Health P…", false, []⟩,
  ⟨"235", "Children…", false, []⟩,
  ⟨"236", "Insolven…", false, []⟩,
  ⟨"237", "System F…", true, []⟩,
  ⟨"238", "System F…", true, []⟩,
  ⟨"239", "Health P…", false, []⟩,
  ⟨"24", "Public H…", false, []⟩,
  ⟨"240", "Road Tra…", false, []⟩,
  ⟨"241", "Health P…", false, []⟩,
  ⟨"242", "Social S…", false, []⟩,
  ⟨"243", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"244", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"245", "Personal…", false, []⟩,
  ⟨"246", "Mental C…", false, []⟩,
  ⟨"247", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"248", "Maximum …", false, []⟩,
  ⟨"249", "Taxi Dri…", false, []⟩,
  ⟨"25", "Provisio…", false, []⟩,
  ⟨"250", "Health P…", false, []⟩
]
private def catalogueNumbers : List String := ["213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
