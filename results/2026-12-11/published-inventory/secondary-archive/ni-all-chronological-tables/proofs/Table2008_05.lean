import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"358", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"359", "Zoonoses…", true, ["- rev. 201…"]⟩,
  ⟨"36", "Trunk Ro…", false, []⟩,
  ⟨"360", "Police S…", false, []⟩,
  ⟨"361", "Magistra…", false, []⟩,
  ⟨"362", "Magistra…", false, []⟩,
  ⟨"363", "Magistra…", false, []⟩,
  ⟨"364", "Personal…", false, []⟩,
  ⟨"365", "Pensions…", false, ["Reg. 4 r…", "Sch. rev…"]⟩,
  ⟨"366", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"367", "Extingui…", false, []⟩,
  ⟨"368", "Control …", false, ["Art. 1 a…", "Art. 2 s…"]⟩,
  ⟨"369", "On-Stree…", false, []⟩,
  ⟨"37", "Zootechn…", true, ["- rev. 201…"]⟩,
  ⟨"370", "Occupati…", false, []⟩,
  ⟨"371", "Housing …", false, []⟩,
  ⟨"372", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"373", "Producer…", false, []⟩,
  ⟨"374", "Maternit…", false, []⟩,
  ⟨"375", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"376", "Grammar …", false, []⟩,
  ⟨"377", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"378", "Housing …", false, []⟩,
  ⟨"379", "Companie…", false, []⟩,
  ⟨"38", "Bluetong…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Rural De…", false, ["- rev. wit…"]⟩,
  ⟨"381", "New Fire…", false, []⟩,
  ⟨"382", "Firefigh…", false, []⟩,
  ⟨"383", "Criminal…", false, []⟩,
  ⟨"384", "Kernan G…", false, []⟩,
  ⟨"385", "Dunhugh …", false, []⟩,
  ⟨"386", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Motor Ve…", false, []⟩,
  ⟨"388", "Occupati…", false, []⟩,
  ⟨"389", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"39", "Travelli…", false, []⟩,
  ⟨"390", "Trunk Ro…", false, []⟩,
  ⟨"391", "Travelli…", false, []⟩,
  ⟨"392", "Roads (S…", false, []⟩,
  ⟨"393", "Portmore…", false, []⟩,
  ⟨"394", "European…", false, ["- rev. wit…"]⟩,
  ⟨"395", "General …", false, []⟩,
  ⟨"396", "Librarie…", false, []⟩,
  ⟨"397", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"399", "Child Ma…", false, []⟩,
  ⟨"4", "Loading …", false, []⟩,
  ⟨"40", "Street W…", false, []⟩,
  ⟨"400", "Tullygra…", false, []⟩,
  ⟨"401", "Rules of…", false, []⟩,
  ⟨"402", "Child Su…", false, []⟩,
  ⟨"403", "Child Su…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 4 a…", "Reg. 7 a…", "Reg. 9A …", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Sch. ren…", "Sch. 2 i…"]⟩,
  ⟨"404", "Child Su…", false, ["Regs. 2 …", "Reg. 4 r…", "Regs. 5 …", "Reg. 8 r…"]⟩,
  ⟨"405", "Infant F…", false, ["Reg. 3 r…"]⟩,
  ⟨"406", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 70 …", "Reg. 131…", "Reg. 132…", "Sch. 9 a…"]⟩
]
private def catalogueNumbers : List String := ["359", "360", "361", "362", "363", "364", "365", "37", "370", "371", "372", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "387", "388", "389", "39", "391", "394", "395", "396", "397", "399", "40", "401", "402", "403", "404", "405", "406"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
