import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"248", "Child Be…", false, []⟩,
  ⟨"249", "Employme…", false, []⟩,
  ⟨"25", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"250", "Employme…", false, []⟩,
  ⟨"251", "Employme…", false, []⟩,
  ⟨"252", "Employme…", false, []⟩,
  ⟨"253", "Conduct …", false, ["- rev. wit…"]⟩,
  ⟨"254", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"255", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"256", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"257", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"258", "Miscella…", true, ["- rev. 199…"]⟩,
  ⟨"259", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"260", "Not prin…", true, []⟩,
  ⟨"261", "Social S…", false, []⟩,
  ⟨"262", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"263", "Statutor…", false, ["Am. -198…", "Appl. wi…", "Reg. 1 a…", "Reg. 2A …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Regs. 9A…", "Reg. 9B …", "Reg. 9C …", "Reg. 13 …", "Reg. 13A…", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 20 …", "Reg. 21A…", "Reg. 22 …", "Sch. ins…", "Sch. am.…", "Sch. ren…", "Sch. 1 a…", "Sch. 2 i…"]⟩,
  ⟨"264", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"265", "Not prin…", true, []⟩,
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"268", "Animals …", true, ["- rev. 198…"]⟩,
  ⟨"269", "Prohibit…", false, ["Sch. rev…"]⟩,
  ⟨"27", "One-Way …", false, []⟩,
  ⟨"270", "Prohibit…", false, []⟩,
  ⟨"271", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Social S…", false, []⟩,
  ⟨"273", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"275", "Local", true, []⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Local", true, []⟩,
  ⟨"278", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Medicine…", false, ["Reg. 3 a…"]⟩,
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
  ⟨"295", "Suppleme…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩
]
private def catalogueNumbers : List String := ["248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "261", "262", "263", "264", "267", "268", "269", "27", "270", "272", "273", "274", "279", "28", "280", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "294", "295"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
