import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Wild Gam…", true, ["- rev. 200…"]⟩,
  ⟨"497", "Court Fu…", false, []⟩,
  ⟨"498", "One-Way …", false, []⟩,
  ⟨"499", "Imported…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Temporar…", true, []⟩,
  ⟨"50", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"500", "Companie…", false, []⟩,
  ⟨"501", "Companie…", false, []⟩,
  ⟨"502", "Parking …", false, []⟩,
  ⟨"503", "One-Way …", false, []⟩,
  ⟨"504", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"505", "Canal Ba…", false, []⟩,
  ⟨"506", "Soho Isl…", false, []⟩,
  ⟨"507", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"508", "Social S…", false, []⟩,
  ⟨"509", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"510", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"511", "Occupati…", false, []⟩,
  ⟨"512", "Roads (S…", false, []⟩,
  ⟨"513", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"514", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"515", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"516", "Insolven…", false, ["- rev. wit…"]⟩,
  ⟨"517", "Roads (S…", false, []⟩,
  ⟨"518", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"519", "Crown Co…", false, ["Rule 1 a…"]⟩,
  ⟨"52", "Waste Co…", true, ["- rev. 200…"]⟩,
  ⟨"520", "Crown Co…", false, ["Rule 1 a…"]⟩,
  ⟨"521", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"522", "Local Go…", false, []⟩,
  ⟨"523", "Criminal…", false, []⟩,
  ⟨"524", "Health S…", false, ["Sch. rev…"]⟩,
  ⟨"525", "Route U6…", false, []⟩,
  ⟨"526", "Mill Roa…", false, []⟩,
  ⟨"527", "Route U9…", false, []⟩,
  ⟨"528", "Section …", true, ["- rev. 199…"]⟩,
  ⟨"529", "Magistra…", false, []⟩,
  ⟨"53", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"530", "Magistra…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

