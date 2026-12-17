import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"34", "Child Su…", false, []⟩,
  ⟨"340", "Communit…", false, []⟩,
  ⟨"341", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"342", "Food Pro…", false, []⟩,
  ⟨"343", "Back Str…", false, []⟩,
  ⟨"344", "Route A3…", false, []⟩,
  ⟨"345", "Route A5…", false, []⟩,
  ⟨"346", "Back Str…", false, []⟩,
  ⟨"347", "Westland…", false, []⟩,
  ⟨"348", "Fire Pre…", false, ["Reg. 3 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 9A …", "Reg. 14 …", "Reg. 16 …"]⟩,
  ⟨"349", "Fishing …", false, []⟩,
  ⟨"35", "Northern…", false, []⟩,
  ⟨"350", "Route U2…", false, []⟩,
  ⟨"351", "Church S…", false, []⟩,
  ⟨"352", "Route A1…", false, []⟩,
  ⟨"353", "Glenbush…", false, []⟩,
  ⟨"354", "Route B3…", false, []⟩,
  ⟨"355", "Caldwell…", false, []⟩,
  ⟨"356", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"357", "Traffic …", false, []⟩,
  ⟨"358", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"359", "Prohibit…", false, []⟩,
  ⟨"36", "Statutor…", true, ["- rev. 200…"]⟩,
  ⟨"360", "Control …", false, []⟩,
  ⟨"361", "Control …", false, []⟩,
  ⟨"362", "Suckler …", false, []⟩,
  ⟨"363", "Beef Spe…", false, ["Reg. 2 a…", "Reg. 5 a…", "Regs. 5 …"]⟩,
  ⟨"364", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"365", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"366", "Public S…", false, []⟩,
  ⟨"367", "Health a…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Regs. 2C…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 19A…", "Reg. 19B…", "Reg. 22A…", "Reg. 22B…", "Reg. 23 …"]⟩,
  ⟨"368", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"369", "Police T…", false, ["Pt. 1A a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Reg. 3 s…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 14 …", "Reg. 20 …", "Reg. 25 …"]⟩,
  ⟨"37", "Industri…", false, []⟩,
  ⟨"370", "Optical …", false, ["Regs. 7 …"]⟩,
  ⟨"371", "Prohibit…", false, []⟩,
  ⟨"372", "Road Veh…", false, []⟩,
  ⟨"373", "Social F…", false, []⟩,
  ⟨"374", "General …", true, ["- rev. 200…"]⟩,
  ⟨"375", "Road Tra…", false, []⟩,
  ⟨"376", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"378", "Renderin…", false, []⟩,
  ⟨"379", "Strangfo…", false, []⟩,
  ⟨"38", "Recognit…", false, ["Art. 2 s…", "Art. 4 s…"]⟩,
  ⟨"380", "Route B1…", false, []⟩,
  ⟨"381", "Route DR…", false, []⟩,
  ⟨"382", "Rowland …", false, []⟩,
  ⟨"383", "Route C1…", false, []⟩,
  ⟨"384", "Lindenwo…", false, []⟩,
  ⟨"385", "Route A2…", false, []⟩,
  ⟨"386", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"387", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"388", "Street W…", false, []⟩,
  ⟨"389", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"39", "Trade Un…", false, []⟩,
  ⟨"390", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"391", "Farm Sub…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"392", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"393", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"394", "Drainage…", true, ["- rev. 200…"]⟩,
  ⟨"395", "Local Go…", false, ["Art. 2 s…", "Sch. 1 s…", "Sch. 2 i…"]⟩,
  ⟨"396", "Police (…", false, []⟩,
  ⟨"397", "Foyle Ar…", false, ["Sch. sub…", "Reg. 2 a…", "Reg. 3 s…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…"]⟩
]
private def catalogueNumbers : List String := ["34", "340", "341", "342", "348", "349", "35", "36", "362", "363", "364", "365", "366", "367", "368", "369", "37", "370", "372", "373", "374", "375", "376", "377", "378", "379", "38", "386", "387", "388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "397"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
