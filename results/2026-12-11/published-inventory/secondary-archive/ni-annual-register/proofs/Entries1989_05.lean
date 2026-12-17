import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Consumer…", false, []⟩,
  ⟨"280", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"281", "Sight Te…", false, ["Reg. 3 a…", "Reg. 4 r…", "Reg. 4 a…"]⟩,
  ⟨"282", "Spelga D…", false, []⟩,
  ⟨"283", "Water (T…", false, []⟩,
  ⟨"284", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"285", "Magistra…", false, []⟩,
  ⟨"286", "Diseases…", false, []⟩,
  ⟨"287", "Rules of…", false, []⟩,
  ⟨"288", "Rules of…", false, []⟩,
  ⟨"289", "Rules of…", false, []⟩,
  ⟨"29", "Criminal…", false, []⟩,
  ⟨"290", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"291", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"292", "Motor Ha…", false, ["Bye-Laws…"]⟩,
  ⟨"293", "Magistra…", false, ["Sch. am.…"]⟩,
  ⟨"294", "Crown Co…", false, []⟩,
  ⟨"295", "Criminal…", false, []⟩,
  ⟨"296", "Crown Co…", false, []⟩,
  ⟨"297", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"298", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Consumer…", false, []⟩,
  ⟨"300", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"301", "Criminal…", false, []⟩,
  ⟨"302", "Magistra…", false, []⟩,
  ⟨"303", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Road Rac…", true, []⟩,
  ⟨"305", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"306", "County C…", false, []⟩,
  ⟨"307", "County C…", false, []⟩,
  ⟨"308", "Emulsifi…", true, ["- rev. 199…"]⟩,
  ⟨"309", "Agricult…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"31", "Price Ma…", false, []⟩,
  ⟨"310", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"311", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"312", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Motor Ve…", false, []⟩,
  ⟨"314", "Motor Ve…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

