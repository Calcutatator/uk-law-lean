import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"280", "Private …", false, []⟩,
  ⟨"281", "Gas (App…", false, []⟩,
  ⟨"282", "Housing …", false, ["Reg. 5 r…"]⟩,
  ⟨"283", "Occupati…", false, []⟩,
  ⟨"284", "Licensin…", false, []⟩,
  ⟨"285", "Goods Ve…", false, []⟩,
  ⟨"286", "Motor Ve…", false, []⟩,
  ⟨"287", "Road Ser…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Control …", false, []⟩,
  ⟨"289", "One-Way …", false, []⟩,
  ⟨"29", "Disease …", false, []⟩,
  ⟨"290", "C334 Der…", false, []⟩,
  ⟨"291", "Food Saf…", false, []⟩,
  ⟨"292", "Smoke Co…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"293", "Legal Ai…", false, []⟩,
  ⟨"294", "Feed (Hy…", true, ["- rev. 201…"]⟩,
  ⟨"295", "Less Fav…", false, []⟩,
  ⟨"296", "Contamin…", false, []⟩,
  ⟨"297", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"298", "Motor Ve…", false, []⟩,
  ⟨"299", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"3", "Electric…", true, ["- rev. 202…"]⟩,
  ⟨"30", "Forestry…", false, []⟩,
  ⟨"300", "General …", false, ["Regs. 2,…"]⟩,
  ⟨"301", "Health a…", false, ["Regs. 2,…", "Reg. 5 a…"]⟩,
  ⟨"302", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"303", "Housing …", false, []⟩,
  ⟨"304", "Seeds (M…", true, ["- rev. 201…"]⟩,
  ⟨"305", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"306", "Roads (S…", false, []⟩,
  ⟨"307", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"308", "Jobseeke…", false, []⟩,
  ⟨"31", "Forestry…", false, []⟩,
  ⟨"32", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"33", "Waste (A…", false, []⟩,
  ⟨"34", "Waste an…", false, []⟩,
  ⟨"35", "Police S…", false, []⟩,
  ⟨"36", "Police P…", false, []⟩,
  ⟨"37", "Student …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

