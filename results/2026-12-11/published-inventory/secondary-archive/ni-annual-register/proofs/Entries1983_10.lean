import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"71", "Sea-Fish…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Welfare …", false, []⟩,
  ⟨"73", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Grasslan…", true, ["- spent (s…"]⟩,
  ⟨"75", "Fisherie…", false, []⟩,
  ⟨"76", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Training…", false, []⟩,
  ⟨"78", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"80", "Industri…", false, []⟩,
  ⟨"81", "One-Way …", false, []⟩,
  ⟨"82", "Bus Lane…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Control …", true, ["- rev. 198…"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Not prin…", true, []⟩,
  ⟨"86", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"87", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"88", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"89", "Not prin…", true, []⟩,
  ⟨"9", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"90", "Not prin…", true, []⟩,
  ⟨"91", "Licensin…", false, []⟩,
  ⟨"92", "Electric…", false, []⟩,
  ⟨"93", "Road Tra…", false, []⟩,
  ⟨"94", "Hire-Pur…", false, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Animals …", false, ["Sch. sub…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "68" "69" = .lt := by decide +kernel

