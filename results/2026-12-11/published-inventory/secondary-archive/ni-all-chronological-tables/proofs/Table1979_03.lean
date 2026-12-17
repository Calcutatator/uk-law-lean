import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"233", "One-Way …", false, []⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Local", true, []⟩,
  ⟨"237", "Local", true, []⟩,
  ⟨"238", "Factorie…", false, []⟩,
  ⟨"239", "Trunks A…", false, []⟩,
  ⟨"24", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"240", "Sugar Co…", true, ["- rev. w.e…"]⟩,
  ⟨"241", "Option M…", false, []⟩,
  ⟨"242", "Social S…", false, ["Am. - 19…", "Appl. wi…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"243", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 1A …", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "Reg. 7 a…", "Reg. 7A …", "Reg. 7B …", "Reg. 8 a…", "Reg. 8A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 16 …", "Reg. 16A…", "Reg. 16Z…", "Reg. 17 …", "Sch. 1 a…"]⟩,
  ⟨"244", "Social S…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 7 h…", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …"]⟩,
  ⟨"245", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Factorie…", false, ["Reg. 5 a…", "Sch. 2 p…"]⟩,
  ⟨"247", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"248", "Legal Ai…", false, []⟩,
  ⟨"249", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"25", "Councill…", false, ["- rev. wit…"]⟩,
  ⟨"250", "Local", true, []⟩,
  ⟨"251", "Game Pre…", true, ["- expired"]⟩,
  ⟨"252", "Local", true, []⟩,
  ⟨"253", "Local", true, []⟩,
  ⟨"254", "Local", true, []⟩,
  ⟨"255", "Local", true, []⟩,
  ⟨"256", "Social S…", false, []⟩,
  ⟨"257", "Restrict…", false, []⟩,
  ⟨"258", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Rates (R…", true, ["- expired"]⟩,
  ⟨"260", "Horse Br…", false, []⟩,
  ⟨"261", "European…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Judgment…", false, ["- rev. wit…"]⟩,
  ⟨"263", "Local", true, []⟩,
  ⟨"264", "Juries (…", false, ["Regs. 1,…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Sch. rev…"]⟩,
  ⟨"265", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"267", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"268", "One-Way …", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"270", "Pneumoco…", false, []⟩,
  ⟨"271", "Pneumoco…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Child Be…", false, []⟩,
  ⟨"273", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"274", "Suppleme…", false, []⟩,
  ⟨"275", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"277", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Local", true, []⟩,
  ⟨"279", "Local", true, []⟩,
  ⟨"28", "Stock Ex…", false, []⟩,
  ⟨"280", "Local", true, []⟩,
  ⟨"281", "Diseases…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["233", "235", "236", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "256", "258", "259", "26", "260", "261", "262", "264", "265", "266", "267", "268", "270", "271", "272", "273", "274", "275", "276", "277", "28", "281"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
