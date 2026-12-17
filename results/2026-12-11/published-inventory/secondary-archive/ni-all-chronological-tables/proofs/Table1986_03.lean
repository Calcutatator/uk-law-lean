import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"233", "Matrimon…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"235", "Housing …", false, []⟩,
  ⟨"236", "Suppleme…", false, []⟩,
  ⟨"237", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"238", "Motor Cy…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Housing …", false, []⟩,
  ⟨"24", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"240", "Suppleme…", false, []⟩,
  ⟨"241", "Legal Ad…", false, []⟩,
  ⟨"242", "Road Rac…", false, []⟩,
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
  ⟨"279", "Ulster S…", false, []⟩,
  ⟨"28", "Fire Ser…", false, []⟩,
  ⟨"280", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"281", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"282", "One-Way …", false, []⟩,
  ⟨"283", "Prohibit…", false, ["Sch. rev…"]⟩,
  ⟨"284", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Camross …", false, []⟩,
  ⟨"286", "Ulster S…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["233", "235", "236", "237", "238", "239", "24", "240", "241", "243", "244", "246", "247", "25", "253", "254", "255", "26", "261", "262", "264", "265", "266", "267", "268", "27", "270", "271", "273", "275", "276", "278", "279", "28", "280", "281", "282", "283", "284", "286"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
