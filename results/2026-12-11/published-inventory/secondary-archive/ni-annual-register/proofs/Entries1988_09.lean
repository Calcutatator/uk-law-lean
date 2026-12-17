import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Family C…", false, ["Reg. 3 r…", "Reg. 11 …", "Reg. 13 …"]⟩,
  ⟨"424", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"425", "Control …", false, []⟩,
  ⟨"426", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Dental C…", false, []⟩,
  ⟨"428", "Main Str…", false, []⟩,
  ⟨"429", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Cycle Ra…", false, []⟩,
  ⟨"430", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"431", "Income S…", false, ["Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 19 …"]⟩,
  ⟨"432", "Occupati…", false, []⟩,
  ⟨"433", "Sweetene…", true, ["- rev. 199…"]⟩,
  ⟨"434", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"435", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"436", "Milk (Am…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"438", "Royal Ul…", false, []⟩,
  ⟨"439", "Royal Ul…", false, []⟩,
  ⟨"44", "Craigavo…", true, []⟩,
  ⟨"440", "Royal Ul…", false, []⟩,
  ⟨"441", "Royal Ul…", false, []⟩,
  ⟨"442", "Royal Ul…", false, []⟩,
  ⟨"443", "Former R…", false, []⟩,
  ⟨"444", "Extingui…", false, []⟩,
  ⟨"445", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"446", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"447", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"448", "Former R…", false, []⟩,
  ⟨"449", "Personal…", true, ["- rev. 201…"]⟩,
  ⟨"45", "Family C…", false, []⟩,
  ⟨"450", "Personal…", false, []⟩,
  ⟨"451", "Health a…", false, []⟩,
  ⟨"46", "Beef Cat…", false, ["- rev. wit…"]⟩,
  ⟨"47", "Sheep Im…", false, ["- rev. 199…"]⟩,
  ⟨"48", "Taxis (O…", false, ["Sch. sub…"]⟩,
  ⟨"49", "Taxis (S…", false, ["Byelaw 2…", "Byelaw 4…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"5", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"50", "Road Rac…", true, []⟩,
  ⟨"51", "Register…", false, []⟩,
  ⟨"52", "Rates (R…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

