import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Not prin…", true, []⟩,
  ⟨"173", "Not prin…", true, []⟩,
  ⟨"174", "Police C…", false, []⟩,
  ⟨"175", "Herring …", true, ["- spent"]⟩,
  ⟨"176", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"177", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"178", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"179", "Not prin…", true, []⟩,
  ⟨"18", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Not prin…", true, []⟩,
  ⟨"181", "Foyle Ar…", false, []⟩,
  ⟨"182", "General …", true, ["- rev. 199…"]⟩,
  ⟨"183", "Rules of…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Industri…", false, []⟩,
  ⟨"186", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"187", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"189", "Legal Ai…", false, []⟩,
  ⟨"19", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"190", "Legal Ai…", false, []⟩,
  ⟨"191", "Suppleme…", false, ["Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 8 r…"]⟩,
  ⟨"192", "Social S…", false, []⟩,
  ⟨"193", "Social S…", false, []⟩,
  ⟨"194", "Not prin…", true, []⟩,
  ⟨"195", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"199", "Not prin…", true, []⟩,
  ⟨"2", "M1-M2 Li…", false, ["Am. - 20…", "Reg. 6 -…"]⟩,
  ⟨"20", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Poisons …", false, ["Sch. Pt.…", "Sch. Pts…"]⟩,
  ⟨"201", "Poisons …", false, ["Reg. 4 a…", "Reg. 6 a…", "Regs. 7,…", "Reg. 12 …", "Regs. 14…", "Reg. 18 …", "Reg. 19 …", "Regs. 20…", "Reg. 22 …", "Reg. 23 …", "Sch. 1 a…", "Schs. 2,…", "Sch. 4 a…", "Sch. 4 r…", "Schs. 6,…", "Sch. 12 …"]⟩,
  ⟨"202", "Game Bir…", true, ["- expired"]⟩,
  ⟨"203", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"205", "Not prin…", true, []⟩,
  ⟨"206", "Magistra…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

