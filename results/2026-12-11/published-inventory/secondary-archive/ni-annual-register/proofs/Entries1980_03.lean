import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Roads (S…", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"208", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"209", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Oil Lamp…", true, ["- rev. SI …"]⟩,
  ⟨"210", "Bees (19…", false, []⟩,
  ⟨"211", "Importat…", true, ["- rev. 200…"]⟩,
  ⟨"212", "Social S…", false, []⟩,
  ⟨"213", "Housing …", false, ["- rev. (wi…"]⟩,
  ⟨"214", "Not prin…", true, []⟩,
  ⟨"215", "Not prin…", true, []⟩,
  ⟨"216", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"217", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"218", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"219", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Readymad…", true, ["- rev. w.e…"]⟩,
  ⟨"220", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Not prin…", true, []⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "College …", true, ["- rev. 198…"]⟩,
  ⟨"224", "Magistra…", false, ["Rules 4,…", "Rule 8A …", "Rule 12 …", "Sch. 1 a…"]⟩,
  ⟨"225", "Magistra…", false, ["Rule 6 a…", "Rule 9 a…", "Rule 12 …"]⟩,
  ⟨"226", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"227", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Local", true, []⟩,
  ⟨"23", "District…", false, []⟩,
  ⟨"230", "Census O…", false, []⟩,
  ⟨"231", "Local", true, []⟩,
  ⟨"232", "Local", true, []⟩,
  ⟨"233", "Local", true, []⟩,
  ⟨"234", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"235", "Local", true, []⟩,
  ⟨"236", "Legal Ad…", true, ["- rev. SI …"]⟩,
  ⟨"237", "Local", true, []⟩,
  ⟨"238", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"239", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"24", "Barnacle…", true, ["- expired"]⟩,
  ⟨"240", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Dressmak…", true, ["- rev. w.e…"]⟩,
  ⟨"242", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .local, .spent, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

