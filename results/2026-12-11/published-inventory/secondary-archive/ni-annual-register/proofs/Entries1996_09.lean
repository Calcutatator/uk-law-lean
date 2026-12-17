import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"45", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"450", "Rural Re…", false, []⟩,
  ⟨"451", "Represen…", false, ["Reg. 1 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …"]⟩,
  ⟨"452", "Children…", false, ["Reg. 2 a…"]⟩,
  ⟨"453", "Arrangem…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 s…", "Reg. 10 …", "Reg. 11 …", "Sch. 2 a…", "Sch. 4 a…"]⟩,
  ⟨"454", "Family L…", false, []⟩,
  ⟨"455", "Children…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…"]⟩,
  ⟨"456", "Plant Pr…", true, ["- rev. 199…"]⟩,
  ⟨"457", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"458", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Employme…", false, ["Mod. - 1…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 8 a…", "Reg. 10 …", "Pt. IV h…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

