import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Establis…", false, []⟩,
  ⟨"280", "Bus Lane…", false, []⟩,
  ⟨"281", "Parking …", false, ["Art. 2 a…", "Art. 5 a…", "Sch. 1 r…"]⟩,
  ⟨"282", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"283", "One-Way …", false, []⟩,
  ⟨"284", "Cycle La…", false, ["Art. 1 a…", "Art. 2 a…"]⟩,
  ⟨"285", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"286", "Child Su…", false, ["Reg. 3 r…"]⟩,
  ⟨"287", "Safety o…", false, []⟩,
  ⟨"288", "Safety o…", false, []⟩,
  ⟨"289", "Safety o…", false, ["Reg. 3 a…"]⟩,
  ⟨"29", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"290", "Off-Stre…", false, []⟩,
  ⟨"291", "Glencam …", false, []⟩,
  ⟨"292", "Street W…", false, []⟩,
  ⟨"293", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"294", "Pensions…", false, []⟩,
  ⟨"295", "Safety o…", false, []⟩,
  ⟨"296", "Health a…", false, []⟩,
  ⟨"297", "Steps to…", false, []⟩,
  ⟨"298", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"299", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"3", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"30", "Potatoes…", false, []⟩,
  ⟨"300", "Barbour …", false, []⟩,
  ⟨"301", "T6 Land …", false, []⟩,
  ⟨"302", "Motor Ve…", true, ["- rev. 202…"]⟩,
  ⟨"303", "Rehabili…", false, []⟩,
  ⟨"304", "Safeguar…", false, ["Art. 2 a…", "Art. 10 …", "Arts. 5 …", "Arts. 24…"]⟩,
  ⟨"305", "Safeguar…", false, ["Art. 3 r…", "Art. 4 r…", "Art. 4 a…", "Art. 5 r…", "Art. 7 r…"]⟩,
  ⟨"306", "Safeguar…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"307", "One-Way …", false, []⟩,
  ⟨"308", "Cycle Ro…", false, []⟩,
  ⟨"309", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"31", "Rates (R…", false, []⟩,
  ⟨"310", "Magistra…", false, []⟩,
  ⟨"311", "Magistra…", false, []⟩,
  ⟨"312", "Access t…", false, []⟩,
  ⟨"313", "Magistra…", false, ["Rules am…", "Rule 2 a…", "Rule 2 r…", "Rule 5 a…", "Rule 6 a…", "Rule 8 a…", "Rules 9,…", "Rules 10…", "Rule 12 …", "Rule 13 …", "Rule 16 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"314", "Legal Ai…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

