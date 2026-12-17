import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"456", "Winter A…", true, ["- expired"]⟩,
  ⟨"457", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"458", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"459", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"46", "Prison (…", true, ["- rev. 198…"]⟩,
  ⟨"460", "Rates (R…", true, ["- expired"]⟩,
  ⟨"461", "Commence…", false, []⟩,
  ⟨"462", "General …", false, []⟩,
  ⟨"463", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"464", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"465", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"466", "Colourin…", true, ["- rev. 199…"]⟩,
  ⟨"467", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"468", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"469", "Corrosiv…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Rates O.…", false, []⟩,
  ⟨"470", "Inflamma…", true, ["- rev. 198…"]⟩,
  ⟨"471", "Inflamma…", true, ["- rev. 198…"]⟩,
  ⟨"472", "Motor Fu…", true, ["- rev. 197…"]⟩,
  ⟨"473", "Firearms…", true, ["- rev. 197…"]⟩,
  ⟨"474", "Explosiv…", false, ["Regs. Co…", "Am. - 19…"]⟩,
  ⟨"475", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"476", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"477", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"478", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"479", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"48", "Rates O.…", true, ["- rev. SI …"]⟩,
  ⟨"480", "Ulster S…", false, []⟩,
  ⟨"481", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"482", "Royal Ul…", false, []⟩,
  ⟨"483", "Ulster S…", false, []⟩,
  ⟨"484", "Royal Ul…", false, []⟩,
  ⟨"485", "Seeds (A…", false, []⟩,
  ⟨"486", "Magistra…", false, []⟩,
  ⟨"487", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"488", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"489", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"49", "Building…", false, []⟩,
  ⟨"490", "Road Veh…", true, ["- rev. SI …"]⟩,
  ⟨"491", "School P…", false, []⟩,
  ⟨"492", "Roads (T…", true, ["- expired"]⟩,
  ⟨"493", "Agricult…", true, ["- spent"]⟩,
  ⟨"494", "Fertilis…", true, ["- rev. 198…"]⟩,
  ⟨"495", "Magistra…", false, []⟩,
  ⟨"496", "National…", true, ["- rev. 197…"]⟩,
  ⟨"497", "Legal Ai…", false, []⟩
]
private def catalogueNumbers : List String := ["457", "46", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "47", "470", "471", "473", "474", "476", "477", "478", "479", "48", "480", "481", "482", "483", "484", "485", "486", "487", "488", "489", "49", "490", "491", "493", "494", "495", "496", "497"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
