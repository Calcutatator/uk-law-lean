import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Polling …", false, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Social S…", false, ["Am. - 19…", "Appl. wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 5 a…", "Sch. 1 a…", "Sch.1 su…", "Sch. 1 P…", "Sch. IA …", "Sch. IB …", "Schs. 1A…", "Sch. 2 s…", "Sch 2 am…", "Sch. 2 P…"]⟩,
  ⟨"176", "Housing …", false, []⟩,
  ⟨"177", "Meetings…", false, []⟩,
  ⟨"178", "Industri…", false, []⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Electric…", false, []⟩,
  ⟨"180", "81/2% Ul…", false, ["- rev. wit…", "81/2% Ul…"]⟩,
  ⟨"182", "Roads (S…", false, ["Am. - 19…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"183", "Cocoa an…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Livestoc…", true, ["- rev. 200…"]⟩,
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
  ⟨"207", "Employme…", false, ["Am. - 19…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

