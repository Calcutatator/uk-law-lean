import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Rate (Re…", false, []⟩,
  ⟨"460", "Preserva…", true, ["- rev. 199…"]⟩,
  ⟨"461", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"462", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"463", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"464", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"465", "Police a…", false, ["Art. 3 a…", "Art. 10 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"466", "Occupati…", false, []⟩,
  ⟨"467", "Criminal…", false, []⟩,
  ⟨"468", "Erskine …", false, []⟩,
  ⟨"469", "Legal Ad…", false, []⟩,
  ⟨"47", "Agricult…", false, []⟩,
  ⟨"470", "Police a…", true, ["- rev. 199…"]⟩,
  ⟨"471", "Royal Ul…", false, []⟩,
  ⟨"472", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"473", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"474", "Disabled…", false, []⟩,
  ⟨"475", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"476", "Gaming a…", true, ["- rev. 199…"]⟩,
  ⟨"477", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"478", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"479", "Magistra…", false, []⟩,
  ⟨"48", "Milk Mar…", false, ["Art. 3 a…", "Art. 3A …", "Art. 11 …", "Art. 13 …", "Art. 14 …", "Arts. 15…", "Art. 17 …", "Art. 19 …", "Art. 21 …", "Art. 27 …", "Art. 41 …", "Art. 44 …", "Art. 45 …", "Art. 46 …", "Art. 48 …", "Art. 58 …", "Arts. 61…", "Arts. 69…", "Art. 72 …", "Art. 74 …", "Art. 76 …"]⟩,
  ⟨"480", "County C…", false, []⟩,
  ⟨"481", "Roads (T…", true, []⟩,
  ⟨"482", "Angling …", true, ["- rev. 200…"]⟩,
  ⟨"483", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"484", "Plant He…", false, []⟩,
  ⟨"485", "Income S…", false, []⟩,
  ⟨"486", "Former R…", false, []⟩,
  ⟨"487", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"488", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"489", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"49", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"490", "Medicine…", false, []⟩,
  ⟨"491", "Medicine…", false, []⟩,
  ⟨"492", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"493", "Medicine…", false, []⟩,
  ⟨"494", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"495", "Social S…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

