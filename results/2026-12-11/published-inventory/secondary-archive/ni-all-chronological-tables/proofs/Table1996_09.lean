import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"488", "Social F…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"489", "Income S…", false, []⟩,
  ⟨"49", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"490", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"491", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"492", "Child Su…", false, []⟩,
  ⟨"493", "Occupati…", false, ["Pt. 2 mo…", "Pt. 2 ap…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12-…", "Reg. 15 …", "Reg. 16 …", "Reg. 16-…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 20A…", "Reg. 21 …", "Reg. 23 …", "Reg. 26 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 37 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41-…", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Regs. 49…", "Reg. 50 …", "Reg. 50A…", "Reg. 52 …", "Reg. 55 …", "Reg. 55-…", "Reg. 57 …", "Reg. 58 …", "Reg. 59 …", "Reg. 60 …", "Reg. 61 …", "Reg. 62 …", "Reg. 63 …", "Reg. 65-…", "Reg. 68 …", "Regs. 69…", "Reg. 72 …", "Reg. 73 …", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 77A…", "Reg. 77-…", "Reg. 79 …", "Sch. 3 a…"]⟩,
  ⟨"494", "Magistra…", false, []⟩,
  ⟨"495", "Family P…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 5 a…", "Arts. 8,…", "Art. 8 a…", "Art. 10 …", "Sch. sub…", "Sch. am.…"]⟩,
  ⟨"496", "Route U7…", false, []⟩,
  ⟨"497", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"498", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"499", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"5", "Royal Ul…", false, []⟩,
  ⟨"50", "Misc. Fo…", true, ["- rev. 200…"]⟩,
  ⟨"500", "Registra…", false, []⟩,
  ⟨"501", "Marriage…", false, []⟩,
  ⟨"502", "Pig Prod…", true, ["- rev. 200…"]⟩,
  ⟨"503", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"504", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"505", "Moorland…", false, []⟩,
  ⟨"506", "Fresh Me…", true, ["- rev. 201…"]⟩,
  ⟨"507", "Medicine…", false, []⟩,
  ⟨"508", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"509", "Protecte…", true, ["- rev. 201…"]⟩,
  ⟨"51", "Bread an…", true, ["- rev. 199…"]⟩,
  ⟨"510", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"511", "Health a…", false, ["Reg. 3 a…", "Reg. 5 a…", "Sch. 2 a…"]⟩,
  ⟨"512", "Health a…", false, []⟩,
  ⟨"513", "Fertilis…", false, ["Regs. ex…"]⟩,
  ⟨"514", "Welfare …", false, []⟩,
  ⟨"515", "Spring T…", true, ["- rev. 201…"]⟩,
  ⟨"516", "Health a…", false, []⟩,
  ⟨"517", "Route U6…", false, []⟩,
  ⟨"518", "Jobseeke…", false, ["Reg. 3 a…", "Regs. 8,…", "Reg. 9 a…"]⟩,
  ⟨"519", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"52", "Cheese a…", true, ["- rev. 199…"]⟩,
  ⟨"520", "Social S…", false, ["Am. - 19…", "Mod. - 1…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 47 …", "Sch.1 am…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"521", "Social S…", false, ["Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"522", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"523", "Motor Ha…", true, ["- rev 2001…"]⟩,
  ⟨"524", "Potatoes…", true, ["- rev. 199…"]⟩,
  ⟨"525", "Health a…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["488", "489", "49", "490", "491", "492", "493", "494", "495", "497", "498", "499", "5", "50", "500", "501", "502", "503", "504", "505", "506", "508", "509", "51", "510", "511", "512", "513", "514", "515", "516", "518", "519", "52", "520", "521", "522", "523", "524", "525"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
