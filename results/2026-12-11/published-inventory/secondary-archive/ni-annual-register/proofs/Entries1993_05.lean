import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"280", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "County C…", false, ["Sch. rev…"]⟩,
  ⟨"283", "Financia…", false, []⟩,
  ⟨"284", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Road Rac…", true, []⟩,
  ⟨"286", "Sheep Im…", false, []⟩,
  ⟨"287", "Pig Impr…", false, []⟩,
  ⟨"288", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"29", "Roads (S…", false, []⟩,
  ⟨"290", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"291", "Temporar…", true, []⟩,
  ⟨"292", "Housing …", false, []⟩,
  ⟨"293", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"294", "Temporay…", true, []⟩,
  ⟨"295", "Road Rac…", true, []⟩,
  ⟨"296", "Route B5…", false, []⟩,
  ⟨"297", "Temporar…", true, []⟩,
  ⟨"298", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Electric…", false, []⟩,
  ⟨"3", "Extingui…", false, []⟩,
  ⟨"30", "Roads (S…", false, []⟩,
  ⟨"300", "Carn Ind…", false, []⟩,
  ⟨"301", "Lower Qu…", false, []⟩,
  ⟨"302", "Industri…", false, []⟩,
  ⟨"303", "Products…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Products…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Animals …", true, ["- rev. 199…"]⟩,
  ⟨"306", "Fish Hea…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Animals …", false, ["Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"308", "Educatio…", false, []⟩,
  ⟨"309", "Churchil…", false, []⟩,
  ⟨"31", "Aflatoxi…", true, ["- rev. 199…"]⟩,
  ⟨"310", "Departme…", false, []⟩,
  ⟨"311", "Income S…", false, ["Regs. 3,…"]⟩,
  ⟨"312", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Nurses, …", false, ["Rule 2 r…", "Rule 7 a…", "Rule 12 …", "Rule 22 …", "Rule 29 …", "Rule 31 …", "Rule 32 …", "Rule 33 …", "Rule 34 …", "Rule 49 …", "Sch. 2 a…"]⟩,
  ⟨"314", "Temporar…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

