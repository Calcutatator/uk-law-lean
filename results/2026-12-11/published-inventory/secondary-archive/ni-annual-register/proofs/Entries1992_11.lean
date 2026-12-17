import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Back Str…", false, []⟩,
  ⟨"497", "Route A2…", false, []⟩,
  ⟨"498", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"499", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"5", "Brookval…", false, []⟩,
  ⟨"50", "Cairn Ga…", false, []⟩,
  ⟨"500", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"501", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"502", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"503", "Companie…", false, []⟩,
  ⟨"504", "Institut…", false, []⟩,
  ⟨"505", "Further …", false, ["Reg. 16 …", "Reg. 17 …", "Reg. 23 …", "Sch. 1 a…"]⟩,
  ⟨"506", "Occupati…", false, []⟩,
  ⟨"507", "Educatio…", false, []⟩,
  ⟨"508", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"509", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Former R…", false, []⟩,
  ⟨"510", "Medicine…", false, []⟩,
  ⟨"511", "Medicine…", false, []⟩,
  ⟨"512", "Medicine…", false, []⟩,
  ⟨"513", "Health a…", false, ["Reg. 5 s…", "Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"514", "Child Be…", false, []⟩,
  ⟨"515", "Public I…", false, ["Rev. wit…"]⟩,
  ⟨"516", "Arran St…", false, []⟩,
  ⟨"517", "Route A5…", false, []⟩,
  ⟨"518", "Local Go…", false, []⟩,
  ⟨"519", "Local Go…", false, []⟩,
  ⟨"52", "Drumbeg …", false, []⟩,
  ⟨"520", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"521", "Social S…", false, []⟩,
  ⟨"522", "Route A3…", false, []⟩,
  ⟨"523", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"524", "Medicine…", false, []⟩,
  ⟨"525", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"526", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"527", "Rotterda…", false, []⟩,
  ⟨"528", "Bains Pl…", false, []⟩,
  ⟨"529", "Ferndale…", false, []⟩,
  ⟨"53", "Great Ge…", false, []⟩,
  ⟨"530", "Woodview…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

