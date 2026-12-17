import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"52", "Misuse o…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

