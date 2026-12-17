import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Route A3…", false, []⟩,
  ⟨"280", "Disabili…", false, []⟩,
  ⟨"281", "Crown Co…", false, []⟩,
  ⟨"282", "Rules of…", false, []⟩,
  ⟨"283", "Rules of…", false, []⟩,
  ⟨"284", "Pensions…", false, []⟩,
  ⟨"285", "Jobseeke…", false, []⟩,
  ⟨"286", "Food Saf…", false, []⟩,
  ⟨"287", "Dairy Pr…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Child Be…", false, ["Reg. 5 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 11 …"]⟩,
  ⟨"289", "Social S…", false, ["Reg. 9 r…", "Reg. 11 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Regs. 20…", "Reg. 22 …"]⟩,
  ⟨"29", "Route U5…", false, []⟩,
  ⟨"290", "Social S…", false, []⟩,
  ⟨"291", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"292", "Police a…", false, []⟩,
  ⟨"293", "County C…", false, []⟩,
  ⟨"294", "County C…", false, []⟩,
  ⟨"295", "County C…", false, []⟩,
  ⟨"296", "Divorce …", true, ["- rev. 200…"]⟩,
  ⟨"297", "Children…", false, []⟩,
  ⟨"298", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Temporar…", true, []⟩,
  ⟨"30", "Employer…", false, ["Regs. 5,…", "Reg. 13 …"]⟩,
  ⟨"300", "Children…", false, ["Art. 1 a…", "Art. 2 a…", "Art. 3 r…", "Art. 3 a…", "Art. 4 a…", "Art. 5A …", "Art. 7 r…", "Art. 9A …", "Art. 15 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"301", "Children…", false, []⟩,
  ⟨"302", "Juvenile…", false, []⟩,
  ⟨"303", "County C…", false, []⟩,
  ⟨"304", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"305", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"306", "Medicine…", false, []⟩,
  ⟨"307", "Pensions…", false, []⟩,
  ⟨"308", "Temporar…", true, []⟩,
  ⟨"309", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"31", "Route A3…", false, []⟩,
  ⟨"310", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"311", "Fodder P…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Oil and …", true, ["- rev. 200…"]⟩,
  ⟨"313", "Vegetabl…", true, ["- rev. 200…"]⟩,
  ⟨"314", "Medicine…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

