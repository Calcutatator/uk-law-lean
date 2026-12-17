import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Control …", false, []⟩,
  ⟨"244", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"245", "Road Rac…", true, []⟩,
  ⟨"246", "Intensiv…", true, ["- rev. 199…"]⟩,
  ⟨"247", "Reportin…", true, ["- rev. 199…"]⟩,
  ⟨"248", "Route A2…", false, []⟩,
  ⟨"249", "Glenbank…", false, []⟩,
  ⟨"25", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"250", "Back Str…", false, []⟩,
  ⟨"251", "Belvoir …", false, []⟩,
  ⟨"252", "Back Str…", false, []⟩,
  ⟨"253", "Importat…", false, ["Art. 2 r…", "Art. 3 a…", "Art. 6 a…", "Art. 7 a…", "Art. 7 s…", "Art. 8 a…", "Art. 8 s…", "Art. 9 a…", "Art. 9 r…", "Art. 10 …", "Art. 11 …", "Art. 13 …", "Art. 16 …", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"254", "Grasslan…", false, []⟩,
  ⟨"255", "Teachers…", false, []⟩,
  ⟨"256", "Route A2…", false, []⟩,
  ⟨"257", "Route C9…", false, []⟩,
  ⟨"258", "Road Rac…", true, []⟩,
  ⟨"259", "Road Rac…", true, []⟩,
  ⟨"26", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"260", "Belfast …", false, []⟩,
  ⟨"261", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"262", "Suppleme…", false, ["Reg. 18 …"]⟩,
  ⟨"263", "Lealies …", false, []⟩,
  ⟨"264", "Companie…", false, ["Table A …", "Table C …"]⟩,
  ⟨"265", "Industri…", false, []⟩,
  ⟨"266", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"267", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Firearms…", true, ["- rev. 199…"]⟩,
  ⟨"269", "Moy Road…", false, []⟩,
  ⟨"27", "Plant Pe…", true, ["- rev. 198…"]⟩,
  ⟨"270", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"271", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Trunk Ro…", false, []⟩,
  ⟨"273", "Housing …", false, []⟩,
  ⟨"274", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"275", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"276", "Suppleme…", false, []⟩,
  ⟨"277", "Roads (T…", false, []⟩,
  ⟨"278", "Royal Ul…", false, []⟩,
  ⟨"279", "Ulster S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

