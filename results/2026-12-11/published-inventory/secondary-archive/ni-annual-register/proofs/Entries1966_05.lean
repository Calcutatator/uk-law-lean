import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "General …", true, ["- rev. 196…"]⟩,
  ⟨"280", "National…", true, ["- spent"]⟩,
  ⟨"281", "National…", true, ["- rev. 198…"]⟩,
  ⟨"282", "Antrim D…", false, []⟩,
  ⟨"283", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"284", "Local Go…", false, []⟩,
  ⟨"285", "Public R…", true, ["- rev. 199…"]⟩,
  ⟨"286", "Census o…", true, ["- expired"]⟩,
  ⟨"287", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Antioxid…", true, ["- rev. 197…"]⟩,
  ⟨"289", "Local", true, []⟩,
  ⟨"29", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"290", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"291", "Maintena…", false, []⟩,
  ⟨"292", "Magistra…", false, ["Rule 3 r…", "Rule 4 s…", "Rule 5 a…", "Rule 7 a…", "Sch. 2 a…"]⟩,
  ⟨"293", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"294", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"295", "General …", true, ["- rev. 198…"]⟩,
  ⟨"296", "General …", true, ["- rev. 197…"]⟩,
  ⟨"297", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"298", "Sugar Co…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Housing …", true, ["- spent"]⟩,
  ⟨"3", "Game Pre…", true, ["- expired"]⟩,
  ⟨"30", "Sugar Be…", false, []⟩,
  ⟨"300", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"301", "Abstract…", false, ["Am. - 19…"]⟩,
  ⟨"302", "Abstract…", true, ["- rev. 199…"]⟩,
  ⟨"303", "Construc…", false, ["Am. - 19…"]⟩,
  ⟨"304", "Factory …", true, ["- rev. 201…"]⟩,
  ⟨"305", "Local", true, []⟩,
  ⟨"306", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"307", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"308", "Office a…", false, []⟩,
  ⟨"309", "Warble F…", true, ["- expired"]⟩,
  ⟨"31", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"310", "Spring T…", true, ["- spent"]⟩,
  ⟨"311", "Power Pr…", true, ["- rev. 199…"]⟩,
  ⟨"312", "Milk (Su…", true, ["- expired"]⟩,
  ⟨"313", "Destruct…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Industri…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

