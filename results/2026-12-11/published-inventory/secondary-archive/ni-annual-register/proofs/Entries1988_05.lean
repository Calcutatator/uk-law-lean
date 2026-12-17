import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Route DR…", false, []⟩,
  ⟨"280", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"281", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"282", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"283", "County C…", true, ["- rev.1989…"]⟩,
  ⟨"284", "Mountpot…", false, []⟩,
  ⟨"285", "Florence…", false, []⟩,
  ⟨"286", "River Ba…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Diseases…", false, []⟩,
  ⟨"288", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"289", "Prohibit…", false, []⟩,
  ⟨"29", "Vaughan'…", false, []⟩,
  ⟨"290", "Industri…", false, []⟩,
  ⟨"291", "Roads (T…", true, []⟩,
  ⟨"292", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"293", "Judicial…", false, []⟩,
  ⟨"294", "Judicial…", false, ["Art. 4 a…", "Art. 7 a…", "Art. 9 a…", "Art. 10 …", "Art. 11 …", "Art. 12 …", "Art. 13 …"]⟩,
  ⟨"295", "Judicial…", false, []⟩,
  ⟨"296", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Communit…", true, ["- rev. 200…"]⟩,
  ⟨"298", "Social S…", false, []⟩,
  ⟨"299", "Teachers…", false, []⟩,
  ⟨"3", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Ulster S…", false, []⟩,
  ⟨"300", "Licensin…", false, []⟩,
  ⟨"301", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"302", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Family C…", false, ["Regs. 2,…", "Reg. 7 r…", "Reg. 9 a…"]⟩,
  ⟨"304", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Blood Te…", false, []⟩,
  ⟨"306", "Roads (T…", false, []⟩,
  ⟨"307", "Trunk Ro…", false, []⟩,
  ⟨"308", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"309", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"31", "Ulster S…", false, []⟩,
  ⟨"310", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"311", "One-Way …", false, []⟩,
  ⟨"312", "Social S…", false, []⟩,
  ⟨"313", "Pesticid…", true, ["- rev. 199…"]⟩,
  ⟨"314", "Housing …", false, ["Regs. 5,…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

