import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Industri…", false, []⟩,
  ⟨"460", "Route DR…", false, []⟩,
  ⟨"461", "Welfare …", false, []⟩,
  ⟨"462", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"463", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"464", "Royal Ul…", false, []⟩,
  ⟨"465", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"466", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"467", "Urban Cl…", false, []⟩,
  ⟨"468", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"469", "Control …", false, []⟩,
  ⟨"47", "Abbotts …", false, []⟩,
  ⟨"470", "Plant Pr…", true, ["- rev. SI2…"]⟩,
  ⟨"471", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"472", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"473", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"474", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"475", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"476", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"477", "Arable A…", false, ["- rev. wit…"]⟩,
  ⟨"478", "Potatoes…", true, ["- rev. 199…"]⟩,
  ⟨"479", "Judicial…", false, []⟩,
  ⟨"48", "The Padd…", false, []⟩,
  ⟨"480", "Social S…", false, []⟩,
  ⟨"481", "Building…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Building…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 15 …", "Sch.1 am…", "Sch. 2 a…", "Schs. 1,…"]⟩,
  ⟨"483", "Social S…", false, ["Reg. 2 r…", "Reg. 6 r…", "Reg. 8 r…"]⟩,
  ⟨"484", "Jobseeke…", false, []⟩,
  ⟨"485", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"486", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"487", "The Squa…", false, []⟩,
  ⟨"488", "Surface …", true, ["- rev. 201…"]⟩,
  ⟨"489", "Surface …", false, ["- rev. wit…"]⟩,
  ⟨"49", "Rates Re…", false, []⟩,
  ⟨"490", "Greystow…", false, []⟩,
  ⟨"491", "Ballymur…", false, []⟩,
  ⟨"492", "Food Saf…", false, []⟩,
  ⟨"493", "Fresh Me…", true, ["- rev. 200…"]⟩,
  ⟨"494", "Meat Pro…", true, ["- rev. 200…"]⟩,
  ⟨"495", "Minced M…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

