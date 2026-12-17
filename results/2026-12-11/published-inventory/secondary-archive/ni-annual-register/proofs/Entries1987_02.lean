import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Statutor…", false, ["Reg. 1 a…", "Reg. 2A …", "Reg. 2 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 8 r…"]⟩,
  ⟨"172", "Suppleme…", false, []⟩,
  ⟨"173", "Suppleme…", false, []⟩,
  ⟨"174", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"175", "State Sc…", true, ["- rev. 199…"]⟩,
  ⟨"176", "State Sc…", false, []⟩,
  ⟨"177", "Industri…", false, []⟩,
  ⟨"178", "Industri…", false, []⟩,
  ⟨"179", "Industri…", false, []⟩,
  ⟨"18", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"180", "Lancaste…", false, []⟩,
  ⟨"181", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Road Rac…", true, []⟩,
  ⟨"184", "Social S…", false, []⟩,
  ⟨"185", "Betting …", false, []⟩,
  ⟨"186", "Betting …", true, ["- rev. 200…"]⟩,
  ⟨"187", "Road Tra…", false, []⟩,
  ⟨"188", "Road Tra…", false, []⟩,
  ⟨"189", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"19", "Health a…", false, []⟩,
  ⟨"190", "General …", true, ["- rev. 199…"]⟩,
  ⟨"191", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"192", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"193", "Lotterie…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Lottery …", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"195", "Amusemen…", false, []⟩,
  ⟨"196", "Petroleu…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 3 s…", "Sch. 1 s…", "Sch. 2 a…"]⟩,
  ⟨"197", "Grasslan…", false, []⟩,
  ⟨"198", "Road Rac…", true, []⟩,
  ⟨"199", "Trunk Ro…", false, []⟩,
  ⟨"2", "Animals …", false, []⟩,
  ⟨"20", "Social S…", false, []⟩,
  ⟨"200", "Health a…", false, []⟩,
  ⟨"201", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"202", "Major St…", false, []⟩,
  ⟨"203", "Road Rac…", true, []⟩,
  ⟨"204", "Industri…", false, []⟩,
  ⟨"205", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Teachers…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

