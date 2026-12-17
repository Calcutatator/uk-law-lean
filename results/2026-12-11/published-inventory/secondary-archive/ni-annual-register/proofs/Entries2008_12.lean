import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"71", "Parking …", false, ["Art. 1 a…", "Art. 2 a…", "Sch. 1 a…"]⟩,
  ⟨"72", "Kirk Roa…", false, []⟩,
  ⟨"73", "Pneumoco…", false, []⟩,
  ⟨"74", "Off-Stre…", false, []⟩,
  ⟨"75", "Waste (A…", false, []⟩,
  ⟨"76", "Conduct …", false, []⟩,
  ⟨"77", "Producer…", false, []⟩,
  ⟨"78", "Penalty …", false, []⟩,
  ⟨"79", "Special …", false, ["Reg. 3 a…"]⟩,
  ⟨"8", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"80", "Loading …", false, []⟩,
  ⟨"81", "Disabili…", false, []⟩,
  ⟨"82", "Meat Pro…", true, ["- rev. 201…"]⟩,
  ⟨"83", "Pig Prod…", false, []⟩,
  ⟨"84", "Guarante…", false, []⟩,
  ⟨"85", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Road Rac…", true, []⟩,
  ⟨"87", "Prescrip…", false, []⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "Meat (Of…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Parking …", false, []⟩,
  ⟨"90", "Recovery…", false, []⟩,
  ⟨"91", "Health a…", false, []⟩,
  ⟨"92", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"93", "Welfare …", false, []⟩,
  ⟨"94", "Insolven…", false, []⟩,
  ⟨"95", "Certific…", false, []⟩,
  ⟨"96", "Health a…", false, []⟩,
  ⟨"97", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"98", "Eggs and…", true, ["- rev. 200…"]⟩,
  ⟨"99", "Rice Pro…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "70" "71" = .lt := by decide +kernel

