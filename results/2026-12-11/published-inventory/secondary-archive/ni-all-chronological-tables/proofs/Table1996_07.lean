import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"407", "Electric…", false, ["Mod. - 2…"]⟩,
  ⟨"408", "Traffic …", false, []⟩,
  ⟨"409", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Legal Ai…", false, []⟩,
  ⟨"411", "Legal Ad…", false, []⟩,
  ⟨"412", "Medicine…", false, []⟩,
  ⟨"413", "Medicine…", false, []⟩,
  ⟨"414", "Main Str…", false, []⟩,
  ⟨"415", "Holywood…", false, []⟩,
  ⟨"416", "General …", true, ["- rev. 200…"]⟩,
  ⟨"417", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Sex Disc…", false, []⟩,
  ⟨"419", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"42", "Temporar…", true, []⟩,
  ⟨"420", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"421", "Disabili…", false, []⟩,
  ⟨"422", "Child Be…", false, ["Reg. 3 r…"]⟩,
  ⟨"423", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"424", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"425", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"426", "Driving …", false, ["Sch. 1 r…"]⟩,
  ⟨"427", "Heads of…", true, ["- rev. 199…"]⟩,
  ⟨"428", "Heads of…", true, ["- rev. 199…"]⟩,
  ⟨"429", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"43", "Trunk Ro…", false, []⟩,
  ⟨"430", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"431", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"432", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"433", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"434", "Definiti…", false, ["Reg. 2 a…"]⟩,
  ⟨"435", "Emergenc…", false, []⟩,
  ⟨"436", "Tennent …", false, []⟩,
  ⟨"437", "Route A4…", false, []⟩,
  ⟨"438", "Adoption…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 6 a…"]⟩,
  ⟨"439", "Health a…", false, []⟩,
  ⟨"44", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"440", "Jobseeke…", false, []⟩,
  ⟨"441", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"442", "Genetica…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"443", "Contact …", false, []⟩,
  ⟨"444", "Day Care…", false, []⟩,
  ⟨"445", "Crumlin …", false, []⟩,
  ⟨"446", "Motor Ve…", false, []⟩,
  ⟨"447", "Gas (App…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"448", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"449", "Income S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"45", "One-Way …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["407", "408", "409", "41", "410", "411", "416", "417", "418", "419", "42", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "434", "435", "438", "439", "44", "440", "441", "442", "443", "444", "446", "447", "448", "449", "45"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
