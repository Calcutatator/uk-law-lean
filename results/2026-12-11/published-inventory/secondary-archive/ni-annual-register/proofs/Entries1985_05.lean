import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"280", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"281", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Housing …", false, ["Reg. 2 a…", "Regs. 5 …", "Reg. 9 s…", "Reg. 12 …", "Reg. 15 …", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 28 …", "Reg. 36 …", "Reg. 47 …", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"283", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"284", "Blood Te…", false, []⟩,
  ⟨"285", "Dead Wil…", false, []⟩,
  ⟨"286", "Traffic …", false, []⟩,
  ⟨"287", "Thistle …", false, []⟩,
  ⟨"288", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"289", "Medicine…", false, []⟩,
  ⟨"29", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Medicine…", false, []⟩,
  ⟨"291", "Medicine…", false, []⟩,
  ⟨"292", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"293", "Vehicles…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"295", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Dogs (Bl…", false, []⟩,
  ⟨"297", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Road Hum…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Social S…", false, []⟩,
  ⟨"301", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"305", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"306", "Divis Co…", false, []⟩,
  ⟨"307", "Back Str…", false, []⟩,
  ⟨"308", "Lonsdale…", false, []⟩,
  ⟨"309", "Coates R…", false, []⟩,
  ⟨"31", "County C…", false, []⟩,
  ⟨"310", "Jaffa St…", false, []⟩,
  ⟨"311", "Back Str…", false, []⟩,
  ⟨"312", "Back Str…", false, []⟩,
  ⟨"313", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Interest…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

