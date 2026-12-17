import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"467", "Occupati…", false, []⟩,
  ⟨"468", "Rates (T…", false, []⟩,
  ⟨"469", "Justice …", false, []⟩,
  ⟨"47", "Insolven…", false, []⟩,
  ⟨"470", "Disabili…", false, []⟩,
  ⟨"471", "Feed (Sp…", true, ["- rev. 201…"]⟩,
  ⟨"472", "One-Way …", false, []⟩,
  ⟨"473", "Loading …", false, []⟩,
  ⟨"474", "Westland…", false, []⟩,
  ⟨"475", "Westland…", false, []⟩,
  ⟨"476", "Teemore …", false, []⟩,
  ⟨"477", "Welfare …", false, []⟩,
  ⟨"478", "Healthy …", false, ["Pt. 5 re…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 r…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"479", "Immobili…", false, []⟩,
  ⟨"48", "Occupati…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 18 …", "Reg. 18A…", "Sch. am.…"]⟩,
  ⟨"480", "Children…", false, []⟩,
  ⟨"481", "Food for…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Water Ab…", false, ["Reg. 9A …", "Regs. 10…", "Sch. 4 a…"]⟩,
  ⟨"483", "Water Re…", false, ["- rev. wit…"]⟩,
  ⟨"484", "Recovery…", false, []⟩,
  ⟨"485", "Fishery …", true, ["- rev. 200…"]⟩,
  ⟨"486", "Rules of…", false, []⟩,
  ⟨"487", "Criminal…", false, []⟩,
  ⟨"488", "Phosphor…", true, ["- rev. 201…"]⟩,
  ⟨"489", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"49", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Reg. 2C …", "Reg. 2D …", "Reg. 4 a…"]⟩,
  ⟨"490", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"491", "Struell …", false, []⟩,
  ⟨"492", "Salmonel…", false, []⟩,
  ⟨"493", "Curd Che…", true, ["- rev. 200…"]⟩,
  ⟨"494", "Motor Ve…", false, []⟩,
  ⟨"495", "Goods Ve…", false, []⟩,
  ⟨"496", "Dangerou…", false, []⟩,
  ⟨"497", "Dangerou…", false, []⟩,
  ⟨"498", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"499", "County C…", false, []⟩,
  ⟨"5", "Weighing…", false, ["Applied …", "Reg. 3 a…", "Reg. 3 r…", "Reg. 18 …"]⟩,
  ⟨"50", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"500", "Local Go…", false, ["Order ap…"]⟩,
  ⟨"501", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"502", "Number N…", true, []⟩,
  ⟨"503", "EC Ferti…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"504", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"505", "C91 Vow …", false, []⟩,
  ⟨"506", "Loading …", false, []⟩,
  ⟨"507", "Recovery…", false, ["Reg. 2 a…", "Reg. 2 c…", "Reg. 3A …"]⟩,
  ⟨"508", "Sheep an…", true, ["- rev. 200…"]⟩,
  ⟨"509", "Waste El…", true, ["- rev. 201…"]⟩,
  ⟨"51", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"510", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["467", "468", "469", "47", "470", "471", "477", "478", "479", "48", "480", "481", "482", "483", "484", "485", "486", "487", "488", "489", "49", "492", "493", "494", "495", "496", "497", "498", "499", "5", "50", "500", "501", "503", "504", "507", "508", "509", "51", "510"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
