import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Social S…", false, []⟩,
  ⟨"244", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Medicine…", false, []⟩,
  ⟨"246", "Medicine…", false, []⟩,
  ⟨"247", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"249", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"25", "Road Tra…", true, ["- spent"]⟩,
  ⟨"250", "Local", true, []⟩,
  ⟨"251", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Local", true, []⟩,
  ⟨"253", "Scope of…", false, []⟩,
  ⟨"254", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Firearm …", true, ["- rev. 197…"]⟩,
  ⟨"256", "Highly F…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 7 a…", "Sch. 1 r…"]⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Housing …", false, []⟩,
  ⟨"259", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"26", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"260", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"261", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Chief Ad…", false, []⟩,
  ⟨"263", "Chief Bu…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Water (T…", true, ["- spent"]⟩,
  ⟨"265", "College …", true, ["- rev. 198…"]⟩,
  ⟨"266", "Mourne C…", true, ["- rev. 197…"]⟩,
  ⟨"267", "Teachers…", true, ["- spent"]⟩,
  ⟨"268", "Social S…", false, []⟩,
  ⟨"269", "Pensions…", false, []⟩,
  ⟨"27", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"270", "Pensions…", false, []⟩,
  ⟨"271", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"272", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Peripate…", false, []⟩,
  ⟨"274", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Miscella…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Fluorine…", true, ["- rev. 198…"]⟩,
  ⟨"277", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Building…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

