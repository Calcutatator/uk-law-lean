import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"249", "Educatio…", false, []⟩,
  ⟨"25", "Criminal…", false, []⟩,
  ⟨"250", "Upgraded…", true, ["- rev. 201…"]⟩,
  ⟨"251", "Roads (T…", true, []⟩,
  ⟨"252", "Roads (T…", true, []⟩,
  ⟨"253", "Roads (T…", true, []⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "Legal Ai…", false, []⟩,
  ⟨"256", "Industri…", false, []⟩,
  ⟨"257", "Industri…", false, []⟩,
  ⟨"258", "Northern…", true, ["- rev. 200…"]⟩,
  ⟨"259", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"26", "Carnbroc…", false, []⟩,
  ⟨"260", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"261", "Social S…", false, []⟩,
  ⟨"262", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Roads (T…", true, []⟩,
  ⟨"264", "Temporar…", true, []⟩,
  ⟨"265", "Wilson S…", false, []⟩,
  ⟨"266", "Former R…", false, []⟩,
  ⟨"267", "Rules of…", false, []⟩,
  ⟨"268", "Agricult…", false, []⟩,
  ⟨"269", "County C…", false, []⟩,
  ⟨"27", "Belvoir …", false, []⟩,
  ⟨"270", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"271", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Industri…", false, []⟩,
  ⟨"274", "Industri…", false, []⟩,
  ⟨"275", "Knights'…", false, []⟩,
  ⟨"276", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"277", "Employme…", false, []⟩,
  ⟨"278", "County C…", false, []⟩,
  ⟨"279", "County C…", false, ["Rules 1 …", "Rule 4 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"28", "Danube S…", false, []⟩,
  ⟨"280", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"281", "Off -Str…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Social S…", false, []⟩,
  ⟨"283", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"284", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Payments…", false, []⟩,
  ⟨"286", "Fertilis…", false, ["- rev. wit…"]⟩,
  ⟨"287", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"288", "Educatio…", false, []⟩,
  ⟨"289", "Curricul…", false, ["Art. 2 r…", "Art. 7 s…"]⟩,
  ⟨"29", "Ardagh C…", false, []⟩,
  ⟨"290", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"291", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"292", "Curricul…", false, ["Art. 2 r…", "Art. 6 s…"]⟩,
  ⟨"293", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Industri…", false, []⟩,
  ⟨"295", "Industri…", false, []⟩,
  ⟨"296", "Criminal…", false, []⟩
]
private def catalogueNumbers : List String := ["249", "25", "250", "255", "256", "257", "258", "259", "260", "261", "262", "267", "268", "269", "270", "271", "272", "273", "274", "276", "277", "278", "279", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "290", "291", "292", "293", "294", "295", "296"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
