import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Social S…", false, []⟩,
  ⟨"497", "Family P…", false, []⟩,
  ⟨"498", "Family P…", false, []⟩,
  ⟨"499", "Civil Pa…", true, ["- rev. 201…"]⟩,
  ⟨"5", "Farm Nut…", false, ["Reg. 3 a…"]⟩,
  ⟨"50", "Old Larn…", false, []⟩,
  ⟨"500", "Legal Ai…", false, []⟩,
  ⟨"501", "Legal Ai…", false, []⟩,
  ⟨"502", "Legal Ad…", false, []⟩,
  ⟨"503", "Access t…", false, []⟩,
  ⟨"504", "Prisoner…", false, []⟩,
  ⟨"505", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"506", "Social F…", false, ["Pt. 2 am…", "Appl. wi…", "Reg. 2 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 5 s…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …"]⟩,
  ⟨"507", "Occupati…", false, []⟩,
  ⟨"508", "Cascum R…", false, []⟩,
  ⟨"509", "Occupati…", false, []⟩,
  ⟨"51", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"510", "Prohibit…", false, []⟩,
  ⟨"511", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"512", "Steelsto…", false, []⟩,
  ⟨"513", "State Pe…", false, []⟩,
  ⟨"514", "Company …", false, []⟩,
  ⟨"515", "Bovine P…", true, ["- rev. 200…"]⟩,
  ⟨"516", "Weights …", false, []⟩,
  ⟨"517", "Insolven…", false, []⟩,
  ⟨"518", "Taxis (S…", false, []⟩,
  ⟨"519", "Welfare …", false, []⟩,
  ⟨"52", "Organic …", false, []⟩,
  ⟨"520", "Civil Pa…", false, []⟩,
  ⟨"521", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"522", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"523", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"524", "Fishery …", true, ["- rev. 200…"]⟩,
  ⟨"525", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"526", "Plant Pr…", true, ["- rev. 201…"]⟩,
  ⟨"527", "Lisburn …", false, []⟩,
  ⟨"528", "Pond Par…", false, []⟩,
  ⟨"529", "Derriagh…", true, ["- rev. 201…"]⟩,
  ⟨"53", "Tubercul…", false, []⟩,
  ⟨"530", "Roads (S…", false, ["Art. 4 r…", "Art. 5 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

