import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Seed Pot…", false, []⟩,
  ⟨"497", "Social S…", false, []⟩,
  ⟨"498", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"499", "Plant Pr…", true, ["- rev. 201…"]⟩,
  ⟨"5", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"50", "Teachers…", false, []⟩,
  ⟨"500", "European…", false, ["- rev. wit…"]⟩,
  ⟨"501", "Disabled…", false, []⟩,
  ⟨"502", "Christma…", false, []⟩,
  ⟨"503", "Social S…", false, ["Reg. 2 r…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 s…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"504", "Housing …", false, []⟩,
  ⟨"505", "Crown Co…", false, []⟩,
  ⟨"506", "Housing …", false, ["Reg. 2 r…"]⟩,
  ⟨"507", "Electric…", false, []⟩,
  ⟨"508", "Transmis…", true, ["- rev. 201…"]⟩,
  ⟨"509", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"51", "Social S…", false, []⟩,
  ⟨"510", "Sexual O…", false, []⟩,
  ⟨"511", "Institut…", false, []⟩,
  ⟨"52", "Measurin…", false, []⟩,
  ⟨"53", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"54", "Electric…", false, []⟩,
  ⟨"55", "Offshore…", true, ["- rev. 201…"]⟩,
  ⟨"56", "Police S…", false, []⟩,
  ⟨"57", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"58", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"59", "Bluetong…", false, []⟩,
  ⟨"6", "One-Way …", false, []⟩,
  ⟨"60", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"61", "Traffic …", false, []⟩,
  ⟨"62", "Waiting …", false, []⟩,
  ⟨"63", "Traffic …", false, []⟩,
  ⟨"64", "One-Way …", false, []⟩,
  ⟨"65", "Pensions…", false, []⟩,
  ⟨"66", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"67", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"68", "Rate Rel…", false, []⟩,
  ⟨"69", "Social S…", false, []⟩,
  ⟨"7", "Parking …", false, ["Art. 1 a…", "Art. 3A …", "Art. 4 a…", "Sch. am.…"]⟩,
  ⟨"70", "Daily Pr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

