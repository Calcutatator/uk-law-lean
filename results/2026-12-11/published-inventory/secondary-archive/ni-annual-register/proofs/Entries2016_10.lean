import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"67", "Social S…", false, []⟩,
  ⟨"68", "Pensions…", false, []⟩,
  ⟨"69", "Rates (A…", true, ["- rev. 202…"]⟩,
  ⟨"7", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 11 …", "Art. 12 …", "Sch. 2 s…"]⟩,
  ⟨"70", "Superann…", false, []⟩,
  ⟨"71", "Public S…", true, ["- rev. 201…"]⟩,
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Train Dr…", false, []⟩,
  ⟨"74", "Damages …", false, []⟩,
  ⟨"75", "Zoonoses…", false, []⟩,
  ⟨"76", "Departme…", false, []⟩,
  ⟨"77", "Charitie…", false, []⟩,
  ⟨"78", "Pensions…", false, []⟩,
  ⟨"79", "Producer…", false, []⟩,
  ⟨"8", "Change o…", false, []⟩,
  ⟨"80", "State Pe…", false, []⟩,
  ⟨"81", "Modern S…", false, []⟩,
  ⟨"82", "Police P…", false, []⟩,
  ⟨"83", "Road Rac…", true, []⟩,
  ⟨"84", "Renewabl…", false, []⟩,
  ⟨"85", "Bus Lane…", false, ["Arts. 2-…", "Art. 7 r…", "Sch. rev…"]⟩,
  ⟨"86", "Control …", false, []⟩,
  ⟨"87", "Whole of…", false, []⟩,
  ⟨"88", "State Pe…", false, []⟩,
  ⟨"89", "Departme…", false, []⟩,
  ⟨"9", "Change o…", false, []⟩,
  ⟨"90", "Taxis Ac…", false, []⟩,
  ⟨"91", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"92", "Social S…", false, []⟩,
  ⟨"93", "Magistra…", false, []⟩,
  ⟨"94", "Magistra…", false, ["Rule 4 a…"]⟩,
  ⟨"95", "Waste (A…", false, []⟩,
  ⟨"96", "Waste Ma…", false, []⟩,
  ⟨"97", "Tobacco …", false, []⟩,
  ⟨"98", "Tobacco …", false, ["Sch. am.…"]⟩,
  ⟨"99", "Pensions…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "66" "67" = .lt := by decide +kernel

