import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Route U7…", false, []⟩,
  ⟨"497", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"498", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"499", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"5", "Royal Ul…", false, []⟩,
  ⟨"50", "Misc. Fo…", true, ["- rev. 200…"]⟩,
  ⟨"500", "Registra…", false, []⟩,
  ⟨"501", "Marriage…", false, []⟩,
  ⟨"502", "Pig Prod…", true, ["- rev. 200…"]⟩,
  ⟨"503", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"504", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"505", "Moorland…", false, []⟩,
  ⟨"506", "Fresh Me…", true, ["- rev. 201…"]⟩,
  ⟨"507", "Medicine…", false, []⟩,
  ⟨"508", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"509", "Protecte…", true, ["- rev. 201…"]⟩,
  ⟨"51", "Bread an…", true, ["- rev. 199…"]⟩,
  ⟨"510", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"511", "Health a…", false, ["Reg. 3 a…", "Reg. 5 a…", "Sch. 2 a…"]⟩,
  ⟨"512", "Health a…", false, []⟩,
  ⟨"513", "Fertilis…", false, ["Regs. ex…"]⟩,
  ⟨"514", "Welfare …", false, []⟩,
  ⟨"515", "Spring T…", true, ["- rev. 201…"]⟩,
  ⟨"516", "Health a…", false, []⟩,
  ⟨"517", "Route U6…", false, []⟩,
  ⟨"518", "Jobseeke…", false, ["Reg. 3 a…", "Regs. 8,…", "Reg. 9 a…"]⟩,
  ⟨"519", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"52", "Cheese a…", true, ["- rev. 199…"]⟩,
  ⟨"520", "Social S…", false, ["Am. - 19…", "Mod. - 1…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 47 …", "Sch.1 am…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"521", "Social S…", false, ["Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"522", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"523", "Motor Ha…", true, ["- rev 2001…"]⟩,
  ⟨"524", "Potatoes…", true, ["- rev. 199…"]⟩,
  ⟨"525", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"526", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"527", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"528", "Children…", true, ["- rev. 200…"]⟩,
  ⟨"529", "Church R…", false, []⟩,
  ⟨"53", "Food (Mi…", false, ["Sch. rev…"]⟩,
  ⟨"530", "Bus Lane…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

