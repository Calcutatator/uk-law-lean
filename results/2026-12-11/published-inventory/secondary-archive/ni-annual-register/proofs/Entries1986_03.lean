import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Pneumoco…", false, []⟩,
  ⟨"208", "Pneumoco…", false, ["- rev. wit…"]⟩,
  ⟨"209", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"21", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"210", "Legal Ai…", false, []⟩,
  ⟨"211", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Pensions…", false, []⟩,
  ⟨"214", "Game Bir…", true, ["- expired"]⟩,
  ⟨"215", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"216", "Prohibit…", false, ["Sch. 2 a…"]⟩,
  ⟨"217", "Road Rac…", true, []⟩,
  ⟨"218", "County C…", false, []⟩,
  ⟨"219", "Magistra…", false, ["Rules 2,…"]⟩,
  ⟨"22", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Roads (T…", true, []⟩,
  ⟨"221", "Child Be…", false, []⟩,
  ⟨"222", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Suppleme…", false, []⟩,
  ⟨"224", "Industri…", false, []⟩,
  ⟨"225", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"227", "Meat Pro…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Statutor…", false, ["Art. 2 r…", "Art. 3 a…"]⟩,
  ⟨"230", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"233", "Matrimon…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"235", "Housing …", false, []⟩,
  ⟨"236", "Suppleme…", false, []⟩,
  ⟨"237", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"238", "Motor Cy…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Housing …", false, []⟩,
  ⟨"24", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"240", "Suppleme…", false, []⟩,
  ⟨"241", "Legal Ad…", false, []⟩,
  ⟨"242", "Road Rac…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

