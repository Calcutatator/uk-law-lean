import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"358", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"359", "Waiting …", false, []⟩,
  ⟨"36", "Passenge…", false, ["Reg. 2 a…"]⟩,
  ⟨"360", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Less Fav…", false, ["Reg. 5 a…", "Reg. 4 a…", "Sch. 1 s…"]⟩,
  ⟨"362", "Social S…", false, []⟩,
  ⟨"363", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"364", "Export R…", false, []⟩,
  ⟨"365", "Street W…", false, []⟩,
  ⟨"366", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"367", "Roads (S…", false, ["Sch. 3 r…"]⟩,
  ⟨"368", "Shaftesb…", false, []⟩,
  ⟨"369", "B82 Kill…", false, []⟩,
  ⟨"37", "Housing …", false, []⟩,
  ⟨"370", "A2 Cloon…", false, []⟩,
  ⟨"371", "Police (…", false, []⟩,
  ⟨"372", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"373", "Medicine…", false, []⟩,
  ⟨"374", "Medicine…", false, []⟩,
  ⟨"375", "Student …", false, []⟩,
  ⟨"376", "Supreme …", false, []⟩,
  ⟨"377", "Supreme …", false, []⟩,
  ⟨"378", "County C…", false, []⟩,
  ⟨"379", "Magistra…", false, []⟩,
  ⟨"38", "Prescrib…", false, []⟩,
  ⟨"380", "Judgment…", false, []⟩,
  ⟨"381", "Family P…", false, []⟩,
  ⟨"382", "Independ…", false, ["Art. 2 r…", "Art. 3 r…", "Art. 4 r…", "Art. 5 r…", "Art. 7 r…", "Art. 8 r…"]⟩,
  ⟨"383", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"384", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"385", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"386", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"387", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"388", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"389", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"39", "Prescrib…", false, []⟩,
  ⟨"390", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"391", "Measurin…", false, []⟩,
  ⟨"392", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"393", "Flexible…", false, []⟩,
  ⟨"394", "Companie…", false, []⟩,
  ⟨"395", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"396", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 10 …"]⟩,
  ⟨"397", "Magistra…", false, []⟩,
  ⟨"398", "Magistra…", false, []⟩,
  ⟨"399", "Export R…", false, []⟩,
  ⟨"4", "Land Reg…", false, []⟩,
  ⟨"40", "Rent Boo…", false, []⟩,
  ⟨"400", "Marketin…", false, []⟩
]
private def catalogueNumbers : List String := ["36", "360", "361", "362", "363", "364", "365", "37", "371", "372", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "387", "388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
