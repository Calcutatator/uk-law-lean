import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Llewelly…", false, []⟩,
  ⟨"208", "Planning…", false, []⟩,
  ⟨"209", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"21", "Sea Fish…", false, []⟩,
  ⟨"210", "Health P…", false, []⟩,
  ⟨"211", "Corporat…", false, []⟩,
  ⟨"212", "Health P…", false, []⟩,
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
  ⟨"242", "Social S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

