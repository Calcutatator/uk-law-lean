import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Beef Car…", true, ["- rev. 201…"]⟩,
  ⟨"280", "Pensions…", false, []⟩,
  ⟨"281", "Justice …", false, []⟩,
  ⟨"282", "Justice …", false, []⟩,
  ⟨"283", "Pensions…", false, []⟩,
  ⟨"284", "Food (Ch…", true, ["- rev. 200…"]⟩,
  ⟨"285", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"286", "Reportin…", true, ["- rev. 200…"]⟩,
  ⟨"287", "Electric…", false, []⟩,
  ⟨"288", "Kava-kav…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"289", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"29", "Register…", false, []⟩,
  ⟨"290", "Student …", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"291", "Contact …", false, []⟩,
  ⟨"292", "General …", true, ["- rev. 200…"]⟩,
  ⟨"293", "Disabili…", false, []⟩,
  ⟨"294", "Industri…", false, []⟩,
  ⟨"295", "Building…", true, ["- rev. 201…"]⟩,
  ⟨"296", "Dutch Po…", true, ["- rev. 200…"]⟩,
  ⟨"297", "Potatoes…", false, []⟩,
  ⟨"298", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Social S…", false, ["Reg. 2 r…", "Reg. 8 a…"]⟩,
  ⟨"3", "Firearms…", false, []⟩,
  ⟨"30", "Food (Pi…", true, ["- rev. 201…"]⟩,
  ⟨"300", "Hazardou…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 2B …", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Regs. 16…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 24 …", "Reg. 35 …", "Reg. 37 …", "Reg. 38 …", "Reg. 40 …", "Reg. 42 …", "Reg. 43 …", "Reg. 45 …", "Reg. 47 …", "Reg. 48 …", "Schs. 1,…", "Schs. 3,…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 7 a…", "Sch. 10 …"]⟩,
  ⟨"301", "List of …", true, ["- rev. 201…"]⟩,
  ⟨"302", "Prohibit…", false, []⟩,
  ⟨"303", "Educatio…", false, []⟩,
  ⟨"304", "Trossach…", false, []⟩,
  ⟨"305", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"306", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"307", "Legal Ai…", false, ["Sch. 4 a…"]⟩,
  ⟨"308", "Lissue W…", false, []⟩,
  ⟨"309", "Educatio…", false, []⟩,
  ⟨"31", "Energy (…", false, []⟩,
  ⟨"310", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"311", "General …", false, []⟩,
  ⟨"312", "Prohibit…", false, []⟩,
  ⟨"313", "Castle R…", false, []⟩,
  ⟨"314", "Rules of…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

