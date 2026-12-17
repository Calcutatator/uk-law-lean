import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"135", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"136", "Planning…", false, []⟩,
  ⟨"137", "Planning…", false, []⟩,
  ⟨"138", "Jobseeke…", false, []⟩,
  ⟨"139", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"14", "Food Was…", false, []⟩,
  ⟨"140", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"141", "Superann…", false, []⟩,
  ⟨"142", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"143", "Police A…", false, []⟩,
  ⟨"144", "Fair Emp…", false, []⟩,
  ⟨"145", "Sex Disc…", false, []⟩,
  ⟨"146", "Shared P…", false, []⟩,
  ⟨"147", "Valuatio…", false, []⟩,
  ⟨"148", "Zoonoses…", false, []⟩,
  ⟨"149", "Maternit…", false, []⟩,
  ⟨"15", "Public S…", true, ["- rev. 201…"]⟩,
  ⟨"150", "Statutor…", false, []⟩,
  ⟨"151", "General …", false, ["Sch. 1 a…"]⟩,
  ⟨"152", "Whole of…", false, []⟩,
  ⟨"153", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"154", "Occupati…", false, []⟩,
  ⟨"155", "Occupati…", false, []⟩,
  ⟨"156", "Police P…", false, ["Reg. 9A …"]⟩,
  ⟨"157", "Criminal…", false, []⟩,
  ⟨"158", "Justice …", false, []⟩,
  ⟨"159", "Insolven…", false, []⟩,
  ⟨"16", "Less Fav…", false, ["Reg. 11 …"]⟩,
  ⟨"160", "Local Go…", false, []⟩,
  ⟨"161", "Public S…", false, ["Sch. am.…"]⟩,
  ⟨"162", "Local Go…", false, []⟩,
  ⟨"163", "Social S…", false, []⟩,
  ⟨"164", "Occupati…", false, []⟩,
  ⟨"165", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 8 a…", "Regs 8A-…", "Reg. 9 a…", "Reg. 10 …"]⟩,
  ⟨"166", "Firefigh…", false, ["Reg. 9A …"]⟩,
  ⟨"167", "Health S…", false, ["Reg. 9A …"]⟩,
  ⟨"168", "Justice …", false, []⟩,
  ⟨"169", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"17", "Transiti…", false, []⟩,
  ⟨"170", "Teachers…", false, ["Reg. 9A …"]⟩,
  ⟨"171", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
