import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Temporar…", true, []⟩,
  ⟨"172", "Control …", true, ["- rev. 199…"]⟩,
  ⟨"173", "Control …", false, []⟩,
  ⟨"174", "Material…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Northern…", false, []⟩,
  ⟨"176", "Maternit…", false, ["Regs. 2,…"]⟩,
  ⟨"177", "Temporar…", true, []⟩,
  ⟨"178", "Road Rac…", true, []⟩,
  ⟨"179", "Route A2…", false, []⟩,
  ⟨"18", "Road Tra…", false, []⟩,
  ⟨"180", "Electric…", false, []⟩,
  ⟨"181", "Arable A…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Temporar…", true, []⟩,
  ⟨"183", "Model Sc…", false, []⟩,
  ⟨"184", "Road Rac…", true, []⟩,
  ⟨"185", "Drinking…", true, ["- rev. 199…"]⟩,
  ⟨"186", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"188", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"19", "Downshir…", false, []⟩,
  ⟨"190", "Motorway…", true, ["- rev. 199…"]⟩,
  ⟨"191", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"192", "Alkali, …", false, []⟩,
  ⟨"193", "Public H…", false, []⟩,
  ⟨"194", "Airports…", false, []⟩,
  ⟨"195", "Roads (S…", false, ["Sch. 1 a…"]⟩,
  ⟨"196", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"197", "Royal Ul…", false, ["Part G i…", "Regs. 1A…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. F1 …", "Reg. F2 …", "Reg. F7A…", "Sch. sub…"]⟩,
  ⟨"198", "Aujeszky…", false, ["- rev. wit…"]⟩,
  ⟨"199", "Aujeszky…", false, ["- rev. wit…"]⟩,
  ⟨"2", "Disclosu…", false, []⟩,
  ⟨"20", "Preventi…", false, []⟩,
  ⟨"200", "Road Rac…", true, []⟩,
  ⟨"201", "Traffic …", false, []⟩,
  ⟨"202", "Pharmace…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 9 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"203", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Control …", false, []⟩,
  ⟨"206", "Temporar…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

