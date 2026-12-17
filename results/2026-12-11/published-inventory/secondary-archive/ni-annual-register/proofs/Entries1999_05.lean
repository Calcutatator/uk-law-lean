import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Juvenile…", true, ["- rev. 200…"]⟩,
  ⟨"280", "Kingsway…", false, []⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"283", "Road Rac…", true, []⟩,
  ⟨"284", "Food Saf…", false, []⟩,
  ⟨"285", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"286", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"287", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"288", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"289", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"29", "High Str…", false, []⟩,
  ⟨"290", "Road Rac…", true, []⟩,
  ⟨"291", "Road Rac…", true, []⟩,
  ⟨"292", "Road Rac…", true, []⟩,
  ⟨"293", "Health a…", false, []⟩,
  ⟨"294", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17A…", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Sch. Pt.…", "Sch. am.…", "Sch. rev…", "Sch. 1 r…", "Sch. 2 i…", "Sch. 2 a…"]⟩,
  ⟨"295", "Communit…", true, ["- rev. 200…"]⟩,
  ⟨"296", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"297", "Motorway…", false, []⟩,
  ⟨"298", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"299", "Food (An…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"30", "Corporat…", false, []⟩,
  ⟨"300", "Food (Pe…", true, ["- rev. 200…"]⟩,
  ⟨"301", "Natural …", true, ["- rev. 200…"]⟩,
  ⟨"302", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"304", "Lifting …", false, ["Reg. 2 a…", "Reg. 9 r…", "Reg. 9 a…", "Reg. 11 …", "Regs, 13…", "Sch. 3 r…"]⟩,
  ⟨"305", "Provisio…", false, ["Reg. 4 a…", "Reg. 6 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 18 …", "Reg. 35 …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 5 r…"]⟩,
  ⟨"306", "Race Rel…", false, []⟩,
  ⟨"307", "Animal F…", false, ["- rev. 199…"]⟩,
  ⟨"308", "Bovines …", true, ["- rev. 200…"]⟩,
  ⟨"309", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"31", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"310", "Social S…", false, ["Art. 4 a…", "Art. 9 r…", "Arts. 10…"]⟩,
  ⟨"311", "Sex Disc…", false, ["Reg. 5 r…"]⟩,
  ⟨"312", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"313", "Road Rac…", true, []⟩,
  ⟨"314", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

