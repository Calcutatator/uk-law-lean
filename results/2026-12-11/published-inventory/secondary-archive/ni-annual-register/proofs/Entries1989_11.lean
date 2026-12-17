import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Animals …", false, []⟩,
  ⟨"497", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"498", "Rules of…", false, []⟩,
  ⟨"499", "Medicine…", false, []⟩,
  ⟨"5", "Diseases…", false, ["Applied …"]⟩,
  ⟨"50", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"51", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"52", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"53", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"54", "Medicine…", false, []⟩,
  ⟨"55", "Route A5…", false, []⟩,
  ⟨"56", "Consumer…", true, ["- rev. 200…"]⟩,
  ⟨"57", "Public U…", true, ["- rev. 199…"]⟩,
  ⟨"58", "Ashville…", false, []⟩,
  ⟨"59", "Road Rac…", true, []⟩,
  ⟨"6", "Trunk Ro…", false, []⟩,
  ⟨"60", "Road Rac…", true, []⟩,
  ⟨"61", "Road Rac…", true, []⟩,
  ⟨"62", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Enduring…", false, []⟩,
  ⟨"64", "Enduring…", false, ["Sch. Pt.…"]⟩,
  ⟨"65", "Personal…", false, []⟩,
  ⟨"66", "Road Rac…", true, []⟩,
  ⟨"67", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"68", "Criminal…", false, []⟩,
  ⟨"69", "Weights …", false, ["Art. 2 a…", "Art. 4 a…", "Art. 4 s…", "Art. 5 s…", "Art. 5 r…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 7 s…", "Art. 8 s…", "Art. 9 a…", "Art. 10 …", "Art. 12 …", "Art. 13 …", "Art. 14 …", "Arts. 15…", "Art. 17 …", "Art. 18 …", "Sch. 1 a…", "Sch. 1 s…"]⟩,
  ⟨"7", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"71", "Social F…", false, ["Regs. 1 …"]⟩,
  ⟨"72", "Pensions…", false, []⟩,
  ⟨"73", "Fairley …", false, []⟩,
  ⟨"74", "Former R…", false, []⟩,
  ⟨"75", "Industri…", false, []⟩,
  ⟨"76", "Friendly…", false, []⟩,
  ⟨"77", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"78", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"79", "Rules of…", false, []⟩,
  ⟨"8", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"80", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Legal Ai…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

