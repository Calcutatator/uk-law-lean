import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Fire Ser…", false, []⟩,
  ⟨"280", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"281", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"282", "One-Way …", false, []⟩,
  ⟨"283", "Prohibit…", false, ["Sch. rev…"]⟩,
  ⟨"284", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Camross …", false, []⟩,
  ⟨"286", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Companie…", false, ["Reg. 5 r…", "Reg. 8 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…", "Schs. 4,…", "Sch. 5 r…"]⟩,
  ⟨"288", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"289", "General …", true, ["- rev. 199…"]⟩,
  ⟨"29", "Roads (T…", true, []⟩,
  ⟨"290", "Industri…", false, []⟩,
  ⟨"291", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"292", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"293", "Roads (S…", false, ["Sch. am.…", "Sch. 7 r…"]⟩,
  ⟨"294", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"295", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"297", "Route A2…", false, []⟩,
  ⟨"298", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Milk (Co…", true, ["- rev. SI …"]⟩,
  ⟨"3", "Fixed Pe…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Suffolk …", false, []⟩,
  ⟨"300", "Milk (Pa…", true, ["- rev. 198…"]⟩,
  ⟨"301", "Blood Te…", false, []⟩,
  ⟨"302", "Industri…", false, []⟩,
  ⟨"303", "Social S…", false, []⟩,
  ⟨"304", "Companie…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Companie…", false, ["Reg. 6 a…", "Sch. am.…"]⟩,
  ⟨"306", "Companie…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 7 a…"]⟩,
  ⟨"307", "Measurin…", false, []⟩,
  ⟨"308", "Measurin…", false, ["Reg. 2 r…", "Reg. 17 …", "Reg. 17A…", "Regs. 22…", "Reg. 22B…", "Reg. 23 …", "Reg. 24 …", "Sch. ren…", "Sch. 2 a…"]⟩,
  ⟨"309", "Medical …", true, ["- rev. 199…"]⟩,
  ⟨"31", "Old Rout…", false, []⟩,
  ⟨"310", "Route A2…", false, []⟩,
  ⟨"311", "Weighing…", false, ["Mod. - 2…", "Reg. 2 r…", "Reg. 2 a…", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 22 …", "Reg. 23A…", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 31 …", "Reg. 32A…", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Sch. 2 s…", "Sch. 3 a…"]⟩,
  ⟨"312", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"313", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"314", "Royal Ul…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

