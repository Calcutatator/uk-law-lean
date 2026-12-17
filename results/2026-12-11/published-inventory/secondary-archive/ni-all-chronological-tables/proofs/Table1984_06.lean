import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"421", "Police C…", false, []⟩,
  ⟨"422", "Agricult…", false, []⟩,
  ⟨"423", "Pigs Mar…", false, []⟩,
  ⟨"424", "Social S…", false, []⟩,
  ⟨"425", "Social S…", false, []⟩,
  ⟨"426", "Back Str…", false, []⟩,
  ⟨"427", "Glenrosa…", false, []⟩,
  ⟨"428", "Control …", false, []⟩,
  ⟨"429", "Grasslan…", true, ["- spent"]⟩,
  ⟨"43", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"430", "Restrict…", false, []⟩,
  ⟨"431", "Restrict…", false, []⟩,
  ⟨"432", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"433", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"434", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"435", "Route DR…", false, []⟩,
  ⟨"436", "Greenwal…", false, []⟩,
  ⟨"437", "Hospital…", false, []⟩,
  ⟨"438", "Back Str…", false, []⟩,
  ⟨"439", "Mary Str…", false, []⟩,
  ⟨"44", "Prohibit…", false, []⟩,
  ⟨"440", "Route IN…", false, []⟩,
  ⟨"441", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"442", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"443", "Grasslan…", true, ["- spent"]⟩,
  ⟨"444", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"445", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"446", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"447", "Route B1…", false, []⟩,
  ⟨"448", "Beggs St…", false, []⟩,
  ⟨"449", "Social S…", false, ["Appl. wi…", "Mod. - 1…", "Schs. 1,…"]⟩,
  ⟨"45", "European…", true, ["- rev. 198…"]⟩,
  ⟨"450", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"451", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"46", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"47", "Companie…", false, []⟩,
  ⟨"48", "Companie…", false, []⟩,
  ⟨"49", "Company …", false, ["Reg. 3 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"5", "Social S…", false, []⟩,
  ⟨"50", "Back Str…", false, []⟩,
  ⟨"51", "Rates (R…", true, ["- expired"]⟩,
  ⟨"52", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Suppleme…", false, ["Saved - …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"55", "Hoists a…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Medicine…", false, []⟩,
  ⟨"57", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"58", "Traffic …", false, []⟩,
  ⟨"59", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"6", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"61", "One-Way …", false, []⟩,
  ⟨"62", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"64", "General …", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["421", "422", "423", "424", "425", "428", "429", "43", "433", "434", "44", "441", "442", "443", "444", "445", "446", "449", "45", "450", "451", "46", "47", "48", "49", "5", "51", "52", "53", "54", "55", "57", "58", "59", "6", "60", "61", "62", "63", "64"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
