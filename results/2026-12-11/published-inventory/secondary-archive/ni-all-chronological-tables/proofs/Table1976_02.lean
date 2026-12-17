import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"185", "Road Ser…", true, ["- rev. 198…"]⟩,
  ⟨"186", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"187", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"189", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Children…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"192", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"193", "Friendly…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"195", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"196", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"198", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"199", "General …", true, ["- rev. 198…"]⟩,
  ⟨"2", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Medicine…", false, []⟩,
  ⟨"202", "Summary …", false, ["- spent"]⟩,
  ⟨"203", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"204", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"205", "Supreme …", true, ["- supersed…"]⟩,
  ⟨"206", "Patients…", true, ["- rev. 198…"]⟩,
  ⟨"207", "Employme…", false, ["Am. - 19…"]⟩,
  ⟨"208", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"209", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Resettle…", false, ["- rev. wit…"]⟩,
  ⟨"211", "Game Pre…", true, ["- expired"]⟩,
  ⟨"212", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"216", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Coroners…", false, []⟩,
  ⟨"218", "Industri…", true, ["- spent"]⟩,
  ⟨"219", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Revaluat…", false, ["- rev. wit…"]⟩,
  ⟨"220", "Jurors (…", true, ["- spent"]⟩,
  ⟨"221", "Child Be…", true, ["- spent"]⟩,
  ⟨"222", "Child Be…", false, []⟩,
  ⟨"223", "Child Be…", false, ["Am.- 197…", "Mod. - S…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2 m…", "Reg. 4 r…"]⟩
]
private def catalogueNumbers : List String := ["185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "200", "202", "203", "204", "205", "206", "207", "208", "209", "210", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
