import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"239", "Set-Asid…", false, []⟩,
  ⟨"24", "Home Los…", false, []⟩,
  ⟨"240", "Pneumoco…", false, []⟩,
  ⟨"241", "Road Rac…", true, []⟩,
  ⟨"242", "Road Rac…", true, []⟩,
  ⟨"243", "Traffic …", false, []⟩,
  ⟨"244", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"245", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"246", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"247", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Roads (T…", true, []⟩,
  ⟨"249", "Family C…", false, ["Reg. 6 r…", "Reg. 9 r…", "Reg. 10 …"]⟩,
  ⟨"25", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"250", "Adopted …", true, ["- rev. 199…"]⟩,
  ⟨"251", "Petroleu…", true, ["- rev. 199…"]⟩,
  ⟨"252", "Adoption…", false, []⟩,
  ⟨"253", "Adoption…", false, ["Reg.1 am…", "Regs. 2,…", "Reg. 5 a…", "Reg. 5A …", "Reg. 7 m…", "Reg. 8 a…", "Regs. 8 …", "Regs. 12…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Sch. am.…"]⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"256", "Roads (S…", false, ["Art. 3 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"257", "Roads (S…", false, ["Art. 2 r…", "Art. 3 r…"]⟩,
  ⟨"258", "Roads (T…", true, []⟩,
  ⟨"259", "Roads (T…", true, []⟩,
  ⟨"26", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"260", "Housing …", false, ["Regs. 3,…"]⟩,
  ⟨"261", "Tetrachl…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Road Rac…", true, []⟩,
  ⟨"263", "River Co…", false, []⟩,
  ⟨"264", "Carnraws…", false, []⟩,
  ⟨"265", "Former R…", false, []⟩,
  ⟨"266", "Ballyora…", false, []⟩,
  ⟨"267", "Road Rac…", true, []⟩,
  ⟨"268", "Sight Te…", true, ["- rev. 198…"]⟩,
  ⟨"269", "General …", true, ["- rev. 200…"]⟩,
  ⟨"27", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"270", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"271", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"273", "Medicine…", false, []⟩,
  ⟨"274", "Medicine…", false, []⟩,
  ⟨"275", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Former R…", false, []⟩,
  ⟨"277", "Boyd Str…", false, []⟩,
  ⟨"278", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"279", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"28", "Consumer…", false, []⟩,
  ⟨"280", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"281", "Sight Te…", false, ["Reg. 3 a…", "Reg. 4 r…", "Reg. 4 a…"]⟩,
  ⟨"282", "Spelga D…", false, []⟩,
  ⟨"283", "Water (T…", false, []⟩,
  ⟨"284", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"285", "Magistra…", false, []⟩,
  ⟨"286", "Diseases…", false, []⟩,
  ⟨"287", "Rules of…", false, []⟩,
  ⟨"288", "Rules of…", false, []⟩,
  ⟨"289", "Rules of…", false, []⟩,
  ⟨"29", "Criminal…", false, []⟩,
  ⟨"290", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"291", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"292", "Motor Ha…", false, ["Bye-Laws…"]⟩
]
private def catalogueNumbers : List String := ["239", "24", "240", "243", "245", "246", "247", "249", "25", "250", "251", "252", "253", "255", "256", "257", "26", "260", "261", "268", "269", "27", "270", "271", "275", "278", "279", "28", "280", "281", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
