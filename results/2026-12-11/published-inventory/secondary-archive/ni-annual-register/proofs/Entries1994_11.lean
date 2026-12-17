import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Medicine…", false, []⟩,
  ⟨"497", "Local Go…", false, []⟩,
  ⟨"498", "Local Go…", false, []⟩,
  ⟨"499", "Medical …", true, ["- rev. 199…"]⟩,
  ⟨"5", "Trunk Ro…", false, []⟩,
  ⟨"50", "Fair Emp…", false, []⟩,
  ⟨"500", "General …", true, ["- rev. 199…"]⟩,
  ⟨"501", "Legahory…", false, []⟩,
  ⟨"502", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"51", "Superann…", false, []⟩,
  ⟨"52", "Quick-Fr…", false, []⟩,
  ⟨"53", "Homes In…", false, ["- rev. wit…"]⟩,
  ⟨"54", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"55", "Educatio…", false, []⟩,
  ⟨"56", "Rates (R…", false, []⟩,
  ⟨"57", "Health a…", false, []⟩,
  ⟨"58", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Milk Mar…", false, []⟩,
  ⟨"6", "Notifica…", true, ["- rev. SI …"]⟩,
  ⟨"60", "Milk Mar…", false, []⟩,
  ⟨"61", "Temporar…", true, []⟩,
  ⟨"62", "Health a…", false, []⟩,
  ⟨"63", "Health a…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"64", "Health a…", false, ["Sch. am.…"]⟩,
  ⟨"65", "Health a…", false, ["Sch. 10 …", "Sch. 11 …", "Sch. 13 …", "Sch. 12 …", "Sch. 16 …", "Sch. 17 …", "Sch. 20 …"]⟩,
  ⟨"66", "Health a…", false, []⟩,
  ⟨"67", "Mater In…", true, ["- rev. 200…"]⟩,
  ⟨"68", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"69", "Guarante…", false, []⟩,
  ⟨"7", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"70", "Temporar…", true, []⟩,
  ⟨"71", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"74", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"75", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"78", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Social S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

