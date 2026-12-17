import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"374", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Suppleme…", false, []⟩,
  ⟨"376", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"377", "Social S…", false, []⟩,
  ⟨"378", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"38", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"380", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"381", "Social S…", false, []⟩,
  ⟨"382", "Social S…", false, ["Reg. 2 r…", "Reg. 4 a…"]⟩,
  ⟨"383", "Harvey S…", false, []⟩,
  ⟨"384", "Restrict…", false, []⟩,
  ⟨"385", "Coolmill…", false, []⟩,
  ⟨"386", "Trunk Ro…", false, []⟩,
  ⟨"387", "Glasvey …", false, []⟩,
  ⟨"388", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"389", "Roads (S…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"390", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Restrict…", false, []⟩,
  ⟨"392", "Route C3…", false, []⟩,
  ⟨"393", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"395", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"396", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"397", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"398", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"399", "Old Rout…", false, []⟩,
  ⟨"4", "Social S…", false, []⟩,
  ⟨"40", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"400", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"401", "Road Tra…", false, []⟩,
  ⟨"402", "Meat Ins…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 i…"]⟩,
  ⟨"403", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"404", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"405", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"406", "Bread an…", true, ["- rev. 199…"]⟩,
  ⟨"407", "Food Lab…", true, ["- rev. 199…"]⟩,
  ⟨"408", "Meat Pro…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Home Pur…", false, []⟩,
  ⟨"41", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"410", "Market S…", false, []⟩,
  ⟨"411", "Channing…", false, []⟩,
  ⟨"412", "Restrict…", false, []⟩,
  ⟨"413", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"414", "Chrysant…", true, ["- expired"]⟩,
  ⟨"415", "Northern…", false, []⟩,
  ⟨"416", "Meat (St…", true, ["- rev. 198…"]⟩,
  ⟨"417", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"418", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"419", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"42", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"420", "Matrimon…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["374", "375", "376", "377", "378", "379", "38", "380", "381", "382", "388", "389", "39", "390", "393", "394", "395", "396", "397", "398", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "413", "414", "415", "416", "419", "42", "420"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
