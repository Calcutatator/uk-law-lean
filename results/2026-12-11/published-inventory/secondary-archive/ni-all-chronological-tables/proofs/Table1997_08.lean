import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"495", "Minced M…", true, ["- rev. 200…"]⟩,
  ⟨"496", "Wild Gam…", true, ["- rev. 200…"]⟩,
  ⟨"497", "Court Fu…", false, []⟩,
  ⟨"498", "One-Way …", false, []⟩,
  ⟨"499", "Imported…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Temporar…", true, []⟩,
  ⟨"50", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"500", "Companie…", false, []⟩,
  ⟨"501", "Companie…", false, []⟩,
  ⟨"502", "Parking …", false, []⟩,
  ⟨"503", "One-Way …", false, []⟩,
  ⟨"504", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"505", "Canal Ba…", false, []⟩,
  ⟨"506", "Soho Isl…", false, []⟩,
  ⟨"507", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"508", "Social S…", false, []⟩,
  ⟨"509", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"510", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"511", "Occupati…", false, []⟩,
  ⟨"512", "Roads (S…", false, []⟩,
  ⟨"513", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"514", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"515", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"516", "Insolven…", false, ["- rev. wit…"]⟩,
  ⟨"517", "Roads (S…", false, []⟩,
  ⟨"518", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"519", "Crown Co…", false, ["Rule 1 a…"]⟩,
  ⟨"52", "Waste Co…", true, ["- rev. 200…"]⟩,
  ⟨"520", "Crown Co…", false, ["Rule 1 a…"]⟩,
  ⟨"521", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"522", "Local Go…", false, []⟩,
  ⟨"523", "Criminal…", false, []⟩,
  ⟨"524", "Health S…", false, ["Sch. rev…"]⟩
]
private def catalogueNumbers : List String := ["478", "479", "480", "481", "482", "483", "484", "485", "486", "488", "489", "49", "492", "493", "494", "495", "496", "497", "499", "5", "50", "500", "501", "504", "507", "508", "509", "51", "511", "514", "515", "516", "518", "519", "52", "520", "521", "522", "523", "524"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
