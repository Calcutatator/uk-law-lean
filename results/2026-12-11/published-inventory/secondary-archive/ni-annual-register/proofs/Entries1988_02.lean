import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"172", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Housing …", false, []⟩,
  ⟨"175", "Plant He…", false, ["- rev. 199…"]⟩,
  ⟨"176", "Personal…", false, ["Reg. 3 r…"]⟩,
  ⟨"177", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"178", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Social S…", false, ["Sch. 1 a…"]⟩,
  ⟨"18", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"180", "Public U…", true, ["- rev. 199…"]⟩,
  ⟨"181", "Industri…", false, []⟩,
  ⟨"182", "Industri…", false, []⟩,
  ⟨"183", "Borough …", false, []⟩,
  ⟨"184", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Firemens…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Housing …", false, []⟩,
  ⟨"187", "Foyle Ar…", false, []⟩,
  ⟨"188", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"189", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"19", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"190", "Motor Ve…", false, []⟩,
  ⟨"191", "Farm Div…", false, []⟩,
  ⟨"192", "Family C…", false, []⟩,
  ⟨"193", "Income S…", false, []⟩,
  ⟨"194", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Trunk Ro…", false, []⟩,
  ⟨"196", "Sheep Sc…", false, []⟩,
  ⟨"197", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"198", "Portmore…", false, []⟩,
  ⟨"199", "Former R…", false, []⟩,
  ⟨"2", "Licensin…", false, []⟩,
  ⟨"20", "Social F…", false, ["Appl. wi…", "Reg. 2 s…", "Reg. 2 a…"]⟩,
  ⟨"200", "Industri…", false, []⟩,
  ⟨"201", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"202", "Licensin…", false, []⟩,
  ⟨"203", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"205", "Family C…", false, ["Reg. 4 r…"]⟩,
  ⟨"206", "Misuse o…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

