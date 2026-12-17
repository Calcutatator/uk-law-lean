import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Waiting …", false, []⟩,
  ⟨"172", "Loading …", false, []⟩,
  ⟨"173", "Universa…", false, []⟩,
  ⟨"174", "Local Go…", false, []⟩,
  ⟨"175", "Court of…", false, []⟩,
  ⟨"176", "Judgment…", false, []⟩,
  ⟨"177", "County C…", false, []⟩,
  ⟨"178", "Family P…", false, []⟩,
  ⟨"179", "Magistra…", false, []⟩,
  ⟨"18", "Environm…", false, []⟩,
  ⟨"180", "Court of…", false, []⟩,
  ⟨"181", "Bereavem…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"182", "Mental C…", true, ["- rev. 201…"]⟩,
  ⟨"183", "Nutrient…", false, []⟩,
  ⟨"184", "Pension …", false, []⟩,
  ⟨"185", "Radiatio…", false, []⟩,
  ⟨"186", "Pharmace…", false, []⟩,
  ⟨"187", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"188", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"189", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"19", "Motorway…", false, []⟩,
  ⟨"190", "Mental C…", false, []⟩,
  ⟨"191", "Review T…", false, []⟩,
  ⟨"192", "Mental C…", false, []⟩,
  ⟨"193", "Mental C…", false, ["Reg. 2 s…"]⟩,
  ⟨"194", "Passenge…", false, []⟩,
  ⟨"195", "Social S…", false, []⟩,
  ⟨"196", "Withdraw…", true, []⟩,
  ⟨"197", "Animal H…", false, []⟩,
  ⟨"198", "Valuatio…", false, []⟩,
  ⟨"199", "Mental C…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 7 a…", "Reg. 7A …", "Reg. 14 …", "Reg. 14A…", "Reg. 17 …", "Reg. 17A…", "Reg. 30 …", "Reg. 30A…", "Reg. 41 …", "Sch. am.…"]⟩,
  ⟨"2", "Universa…", false, []⟩,
  ⟨"20", "Road Veh…", false, []⟩,
  ⟨"200", "Mental C…", false, []⟩,
  ⟨"201", "Jobseeke…", false, []⟩,
  ⟨"202", "Review T…", false, []⟩,
  ⟨"203", "Civil Le…", false, []⟩,
  ⟨"204", "Social S…", false, []⟩,
  ⟨"205", "Employer…", true, ["- rev. 202…"]⟩,
  ⟨"206", "Local Go…", false, ["Regs. 71…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

