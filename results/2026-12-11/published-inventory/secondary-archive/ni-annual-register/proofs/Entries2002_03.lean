import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Road Rac…", true, []⟩,
  ⟨"208", "Road Rac…", true, []⟩,
  ⟨"209", "Animal B…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"210", "Animal B…", false, []⟩,
  ⟨"211", "Superann…", false, []⟩,
  ⟨"212", "Legal Ad…", false, []⟩,
  ⟨"213", "General …", true, ["- rev. 200…"]⟩,
  ⟨"214", "Employme…", false, []⟩,
  ⟨"215", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"216", "Stakehol…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Meat (Ha…", true, ["- rev. 201…"]⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"22", "Adoption…", false, []⟩,
  ⟨"220", "Road Rac…", true, []⟩,
  ⟨"221", "Health a…", false, []⟩,
  ⟨"222", "Social S…", false, ["Regs. 1,…", "Reg. 3 r…", "Regs. 4,…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"223", "Insolven…", false, []⟩,
  ⟨"224", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"225", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"226", "Food and…", true, ["- rev. 200…"]⟩,
  ⟨"227", "Cycle Tr…", false, []⟩,
  ⟨"228", "Ground R…", false, []⟩,
  ⟨"229", "Land Reg…", false, []⟩,
  ⟨"23", "Police E…", false, []⟩,
  ⟨"230", "Allowanc…", false, []⟩,
  ⟨"231", "Change o…", false, []⟩,
  ⟨"232", "Road Rac…", true, []⟩,
  ⟨"233", "Cycle Tr…", false, []⟩,
  ⟨"234", "Roads (S…", false, []⟩,
  ⟨"235", "Cycle Tr…", false, []⟩,
  ⟨"236", "Jobseeke…", false, []⟩,
  ⟨"237", "Social S…", false, []⟩,
  ⟨"238", "Animal B…", false, []⟩,
  ⟨"239", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"24", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"240", "County C…", false, []⟩,
  ⟨"241", "Educatio…", false, ["Reg. 2 r…"]⟩,
  ⟨"242", "Births, …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

