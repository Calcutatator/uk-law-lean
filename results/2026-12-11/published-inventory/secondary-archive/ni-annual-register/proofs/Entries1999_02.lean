import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"172", "Agricult…", false, []⟩,
  ⟨"173", "Escape a…", true, ["- rev. 201…"]⟩,
  ⟨"174", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"175", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"176", "Police (…", false, []⟩,
  ⟨"177", "Trunk Ro…", false, []⟩,
  ⟨"178", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"179", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"18", "Medicine…", false, []⟩,
  ⟨"180", "Roads (S…", false, []⟩,
  ⟨"181", "Traffic …", false, []⟩,
  ⟨"182", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Medicine…", false, []⟩,
  ⟨"184", "Medicine…", false, []⟩,
  ⟨"185", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"188", "Pre-Scho…", false, []⟩,
  ⟨"189", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"19", "Rules of…", false, []⟩,
  ⟨"190", "Local Go…", false, []⟩,
  ⟨"191", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"192", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Meat Pro…", true, ["- rev. 201…"]⟩,
  ⟨"194", "Importat…", false, []⟩,
  ⟨"195", "Glenbank…", false, []⟩,
  ⟨"196", "Disabili…", false, []⟩,
  ⟨"197", "Road Rac…", true, []⟩,
  ⟨"198", "Carwood …", false, []⟩,
  ⟨"199", "Social S…", false, []⟩,
  ⟨"2", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"20", "Register…", false, []⟩,
  ⟨"200", "Legal Ad…", false, []⟩,
  ⟨"201", "Commerci…", false, []⟩,
  ⟨"202", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"203", "Ballygow…", false, []⟩,
  ⟨"204", "Diseases…", false, []⟩,
  ⟨"205", "Poultry …", false, []⟩,
  ⟨"206", "Off-Stre…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

