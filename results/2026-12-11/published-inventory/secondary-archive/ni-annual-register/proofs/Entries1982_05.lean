import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Control …", false, []⟩,
  ⟨"280", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"281", "Local", true, []⟩,
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"284", "Social S…", false, ["Regs. 1 …"]⟩,
  ⟨"285", "Road Tra…", false, []⟩,
  ⟨"286", "Companie…", true, ["- spent"]⟩,
  ⟨"287", "County C…", false, []⟩,
  ⟨"288", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Foyle Ar…", false, []⟩,
  ⟨"29", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Auctions…", false, []⟩,
  ⟨"291", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"292", "Local", true, []⟩,
  ⟨"293", "Local", true, []⟩,
  ⟨"294", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Suppleme…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"296", "Building…", false, []⟩,
  ⟨"297", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"298", "Coffee a…", true, ["- rev. 200…"]⟩,
  ⟨"299", "Public U…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Remand (…", true, ["- spent"]⟩,
  ⟨"30", "Suppleme…", false, []⟩,
  ⟨"300", "Supreme …", false, []⟩,
  ⟨"301", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"302", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"303", "Pensions…", false, []⟩,
  ⟨"304", "Maintena…", true, ["- rev. 198…"]⟩,
  ⟨"305", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"306", "Statutor…", false, ["Reg. 1 a…", "Reg. 4A …", "Reg. 4 a…", "Reg. 8 s…", "Regs. 9,…"]⟩,
  ⟨"307", "Northern…", false, []⟩,
  ⟨"308", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"309", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"31", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"310", "One-Way …", false, ["Art. 4 a…", "Art. 5 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"311", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"312", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"313", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Interest…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .local, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

