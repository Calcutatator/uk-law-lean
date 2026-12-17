import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Specifie…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 7,…", "Reg. 8 s…", "Reg. 8 r…"]⟩,
  ⟨"172", "Organic …", false, ["- rev. wit…"]⟩,
  ⟨"173", "Antivill…", false, []⟩,
  ⟨"174", "Countrys…", false, ["- rev. wit…"]⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"177", "Special …", false, []⟩,
  ⟨"178", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"179", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"18", "Waste Ma…", false, []⟩,
  ⟨"180", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"181", "Road Rac…", true, []⟩,
  ⟨"182", "Bann Roa…", false, []⟩,
  ⟨"183", "Fish Hea…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Unlicens…", false, []⟩,
  ⟨"186", "Financia…", false, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"189", "Olive Oi…", true, ["- rev. SI2…"]⟩,
  ⟨"19", "Disabili…", false, []⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Whole of…", false, []⟩,
  ⟨"192", "European…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Registra…", false, ["- rev. wit…"]⟩,
  ⟨"194", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"195", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"196", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Avian In…", true, ["- rev. 201…"]⟩,
  ⟨"198", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"199", "County C…", false, []⟩,
  ⟨"2", "On-Stree…", false, []⟩,
  ⟨"20", "Deposits…", false, []⟩,
  ⟨"200", "Safeguar…", false, ["Art. 3 a…"]⟩,
  ⟨"201", "Safeguar…", false, []⟩,
  ⟨"202", "Safeguar…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"203", "Safeguar…", false, ["Reg. 3 a…"]⟩,
  ⟨"204", "College …", false, []⟩,
  ⟨"205", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"206", "Old Carr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

