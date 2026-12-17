import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Meat (Of…", false, ["Reg. 6 r…"]⟩,
  ⟨"497", "Fishery …", false, ["Pt. 2 am…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 9 a…", "Sch. sub…"]⟩,
  ⟨"498", "Food Lab…", true, ["- rev. 200…"]⟩,
  ⟨"499", "Shrimp F…", false, []⟩,
  ⟨"5", "Registra…", false, []⟩,
  ⟨"50", "Derrywar…", false, []⟩,
  ⟨"500", "County C…", false, []⟩,
  ⟨"501", "One-Way …", false, []⟩,
  ⟨"502", "On-Stree…", false, []⟩,
  ⟨"503", "Export R…", false, []⟩,
  ⟨"504", "Devonshi…", false, []⟩,
  ⟨"505", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"506", "Infant F…", true, ["- rev. 202…"]⟩,
  ⟨"507", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"508", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"509", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"51", "Deposits…", true, ["- rev. 200…"]⟩,
  ⟨"52", "Rates (R…", false, []⟩,
  ⟨"53", "Flexible…", false, []⟩,
  ⟨"54", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"55", "Criminal…", false, []⟩,
  ⟨"56", "Criminal…", false, []⟩,
  ⟨"57", "Enterpri…", false, ["Order - …"]⟩,
  ⟨"58", "Police a…", false, []⟩,
  ⟨"59", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"6", "Land Reg…", true, ["- rev. 201…"]⟩,
  ⟨"60", "Notifica…", true, ["- rev. 201…"]⟩,
  ⟨"61", "Rates Re…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"62", "Health a…", false, ["Reg. 10 …", "Sch. 8 a…"]⟩,
  ⟨"63", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"64", "Occupati…", false, ["Sch. rev…"]⟩,
  ⟨"65", "Quick-Fr…", true, ["- rev. 200…"]⟩,
  ⟨"66", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"67", "Social S…", false, []⟩,
  ⟨"68", "Avian In…", false, ["Reg. 2 a…", "Reg. 22 …", "Reg. 32 …", "Reg. 40 …", "Reg. 41 …", "Reg. 44 …", "Reg. 45 …", "Reg. 50 …", "Reg. 63 …", "Reg. 71 …", "Reg. 84 …"]⟩,
  ⟨"69", "Avian In…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 22 …", "Sch. am.…"]⟩,
  ⟨"7", "Motor Ve…", false, []⟩,
  ⟨"70", "Avian In…", false, ["Reg. 5 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 18 …"]⟩,
  ⟨"71", "Prohibit…", false, []⟩,
  ⟨"72", "Rates (R…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

