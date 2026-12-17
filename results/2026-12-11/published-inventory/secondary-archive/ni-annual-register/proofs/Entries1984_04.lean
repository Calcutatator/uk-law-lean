import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Route DR…", false, []⟩,
  ⟨"244", "Child Be…", false, []⟩,
  ⟨"245", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 4 …", "Reg. 7A …", "Reg. 7B …", "Regs. 8,…", "Regs. 9 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Regs. 23…", "Reg. 31 …", "Reg. 32 …", "Part IV …"]⟩,
  ⟨"246", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"249", "Route B2…", false, []⟩,
  ⟨"25", "London S…", false, []⟩,
  ⟨"250", "Owenbeg …", false, []⟩,
  ⟨"251", "Road Rac…", true, []⟩,
  ⟨"252", "Level Cr…", false, []⟩,
  ⟨"253", "Criminal…", false, []⟩,
  ⟨"254", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"255", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"256", "Road Rac…", true, []⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"260", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"261", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"262", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"263", "Route A2…", false, []⟩,
  ⟨"264", "Ventry L…", false, []⟩,
  ⟨"265", "Route UR…", false, []⟩,
  ⟨"266", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"267", "Family I…", false, []⟩,
  ⟨"268", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"269", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"27", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"270", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"271", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Level Cr…", false, []⟩,
  ⟨"273", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"274", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Level Cr…", false, []⟩,
  ⟨"276", "Child Be…", false, []⟩,
  ⟨"277", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Suppleme…", false, []⟩,
  ⟨"279", "(Appoint…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

