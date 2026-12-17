import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"515", "Public I…", false, ["Rev. wit…"]⟩,
  ⟨"516", "Arran St…", false, []⟩,
  ⟨"517", "Route A5…", false, []⟩,
  ⟨"518", "Local Go…", false, []⟩,
  ⟨"519", "Local Go…", false, []⟩,
  ⟨"52", "Drumbeg …", false, []⟩,
  ⟨"520", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"521", "Social S…", false, []⟩,
  ⟨"522", "Route A3…", false, []⟩,
  ⟨"523", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"524", "Medicine…", false, []⟩,
  ⟨"525", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"526", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"527", "Rotterda…", false, []⟩,
  ⟨"528", "Bains Pl…", false, []⟩,
  ⟨"529", "Ferndale…", false, []⟩,
  ⟨"53", "Great Ge…", false, []⟩,
  ⟨"530", "Woodview…", false, []⟩,
  ⟨"531", "Educatio…", false, []⟩,
  ⟨"532", "Lincoln …", false, []⟩,
  ⟨"533", "Route A5…", false, []⟩,
  ⟨"534", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"535", "Manual H…", false, ["Reg. 4 a…"]⟩,
  ⟨"536", "Route A5…", false, []⟩,
  ⟨"537", "Weighing…", true, ["- rev. 200…"]⟩,
  ⟨"538", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"539", "Horses (…", false, []⟩,
  ⟨"54", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"540", "Horses (…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 i…"]⟩,
  ⟨"541", "Magistra…", false, []⟩,
  ⟨"542", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"543", "County C…", false, []⟩,
  ⟨"544", "Back Str…", false, []⟩,
  ⟨"545", "Route C6…", false, []⟩,
  ⟨"546", "Medicine…", false, []⟩,
  ⟨"547", "Local Go…", false, ["Rev. in …", "Reg. B1 …", "Reg. B5 …", "Reg. C11…", "Reg. C15…", "Reg. E2 …", "Reg. E4 …", "Reg. E5 …", "Reg. E8 …", "Reg. E10…", "Reg. E11…", "Reg. J2 …", "Reg. J4 …", "Reg. J6 …", "Reg. J7 …", "Reg. J8 …", "Reg. J9 …", "Reg. L5 …", "Sch. 1 a…", "Sch. 2 P…", "Sch. 6 a…", "Sch. 16 …", "Sch. 17 …", "Sch. 19 …", "Sch. 20 …"]⟩,
  ⟨"548", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"549", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"55", "Road Tra…", false, []⟩,
  ⟨"550", "Ballycol…", false, []⟩,
  ⟨"551", "Route UI…", false, []⟩,
  ⟨"552", "Diseases…", false, []⟩,
  ⟨"553", "Route B1…", false, []⟩,
  ⟨"554", "Sylvan S…", false, []⟩,
  ⟨"555", "Level Cr…", false, []⟩,
  ⟨"556", "Level Cr…", false, []⟩,
  ⟨"557", "Social S…", false, []⟩,
  ⟨"558", "Milk Mar…", false, []⟩,
  ⟨"559", "Milk (St…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"560", "Social S…", false, []⟩,
  ⟨"561", "Social S…", false, []⟩,
  ⟨"562", "Social S…", false, []⟩,
  ⟨"563", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"564", "Social S…", false, []⟩,
  ⟨"565", "Farm and…", false, []⟩,
  ⟨"566", "Farm Bus…", false, []⟩,
  ⟨"567", "Compulso…", true, ["- rev. 199…"]⟩,
  ⟨"568", "Interest…", true, ["- rev. 199…"]⟩,
  ⟨"569", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"57", "Road Rac…", true, []⟩,
  ⟨"570", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"571", "Diseases…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["515", "518", "519", "520", "521", "526", "531", "534", "535", "537", "538", "539", "54", "540", "541", "542", "543", "547", "548", "549", "55", "552", "555", "556", "557", "558", "559", "56", "560", "561", "562", "563", "564", "565", "566", "567", "568", "569", "570", "571"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
