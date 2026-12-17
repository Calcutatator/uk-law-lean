import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"244", "Londonde…", false, []⟩,
  ⟨"245", "Parking …", false, []⟩,
  ⟨"246", "Road Rac…", true, []⟩,
  ⟨"247", "Energy (…", false, []⟩,
  ⟨"248", "Less Fav…", false, []⟩,
  ⟨"249", "Electric…", false, []⟩,
  ⟨"25", "Planning…", false, []⟩,
  ⟨"250", "Taxis (L…", false, []⟩,
  ⟨"251", "Loading …", false, []⟩,
  ⟨"252", "Footways…", true, ["- rev. 202…"]⟩,
  ⟨"253", "Ballinde…", false, []⟩,
  ⟨"254", "Biocidal…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 4 a…", "Sch. am.…"]⟩,
  ⟨"255", "Criminal…", false, []⟩,
  ⟨"256", "Charitie…", false, []⟩,
  ⟨"257", "Taxis (2…", false, []⟩,
  ⟨"258", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"259", "Human Me…", false, []⟩,
  ⟨"26", "Health a…", false, []⟩,
  ⟨"260", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"261", "Honey Re…", false, ["Reg. 3 a…", "Reg. 18A…"]⟩,
  ⟨"262", "Insolven…", false, []⟩,
  ⟨"263", "Parking …", false, ["Art. 4 r…"]⟩,
  ⟨"264", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"265", "Classifi…", false, []⟩,
  ⟨"266", "Optical …", false, []⟩,
  ⟨"267", "Waiting …", false, ["Art. 3 a…", "Sch. am.…"]⟩,
  ⟨"268", "Cycle Ro…", false, []⟩,
  ⟨"269", "Traffic …", false, []⟩,
  ⟨"27", "Provisio…", false, ["Reg. 2 a…", "Reg. 7 r…", "Reg. 8 s…", "Regs. 8A…", "Reg. 14 …", "Reg. 15A…", "Regs. 21…", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"270", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 12 …", "Sch. 2 a…"]⟩,
  ⟨"271", "Local Go…", false, []⟩,
  ⟨"272", "Funded P…", false, []⟩,
  ⟨"273", "Planning…", false, []⟩,
  ⟨"274", "Smoke Co…", false, []⟩,
  ⟨"275", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"276", "Industri…", false, []⟩,
  ⟨"277", "Transpor…", false, []⟩,
  ⟨"278", "Controll…", false, []⟩,
  ⟨"279", "Marine C…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

