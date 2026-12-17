import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"208", "Radioact…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"209", "Environm…", false, []⟩,
  ⟨"21", "Livestoc…", true, ["- rev. 200…"]⟩,
  ⟨"210", "Large Co…", true, ["- rev. 201…"]⟩,
  ⟨"211", "State Pe…", false, []⟩,
  ⟨"212", "Tax Cred…", false, []⟩,
  ⟨"213", "Social S…", false, []⟩,
  ⟨"214", "Traffic …", false, []⟩,
  ⟨"215", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"216", "Route B3…", false, []⟩,
  ⟨"217", "Road Tra…", false, ["Reg. 6 a…"]⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"22", "Back Str…", false, []⟩,
  ⟨"220", "Employme…", false, []⟩,
  ⟨"221", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 i…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 i…"]⟩,
  ⟨"222", "Paternit…", false, ["Reg. 5 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 15 …"]⟩,
  ⟨"223", "Statutor…", false, ["Reg. 3 a…", "Reg. 5 a…"]⟩,
  ⟨"224", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"225", "Road Rac…", true, []⟩,
  ⟨"226", "Carers (…", false, []⟩,
  ⟨"227", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Main Str…", false, []⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Social S…", false, []⟩,
  ⟨"232", "Police (…", false, []⟩,
  ⟨"233", "Gaming (…", false, []⟩,
  ⟨"234", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"235", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"236", "Street W…", false, []⟩,
  ⟨"237", "Police (…", false, []⟩,
  ⟨"238", "Killymoy…", false, []⟩,
  ⟨"239", "Health a…", false, []⟩,
  ⟨"24", "Disabili…", false, []⟩,
  ⟨"240", "Air Qual…", true, ["- rev. 200…"]⟩,
  ⟨"241", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"242", "Infected…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

