import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Bankrupt…", false, []⟩,
  ⟨"136", "Companie…", false, []⟩,
  ⟨"137", "Statutor…", false, ["- rev. wit…"]⟩,
  ⟨"138", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Social S…", false, ["Am.- 199…", "Mod. - 2…"]⟩,
  ⟨"14", "Agricult…", false, []⟩,
  ⟨"140", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"141", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"142", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"143", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"144", "Vehicles…", false, ["Regs. 3,…"]⟩,
  ⟨"145", "Taxis (O…", false, []⟩,
  ⟨"146", "Road Fre…", false, []⟩,
  ⟨"147", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"148", "Control …", false, []⟩,
  ⟨"149", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"15", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Circular…", false, []⟩,
  ⟨"151", "Milk (Am…", true, ["- rev. 199…"]⟩,
  ⟨"152", "Road Rac…", true, []⟩,
  ⟨"153", "Companie…", false, []⟩,
  ⟨"154", "Companie…", false, []⟩,
  ⟨"155", "Companie…", false, []⟩,
  ⟨"156", "Insider …", false, []⟩,
  ⟨"157", "Apple Or…", false, ["- rev. wit…"]⟩,
  ⟨"158", "Slaughte…", false, []⟩,
  ⟨"159", "Meat Shi…", false, []⟩,
  ⟨"16", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"160", "Innis Pa…", false, []⟩,
  ⟨"161", "Laragh R…", false, []⟩,
  ⟨"162", "Planning…", false, []⟩,
  ⟨"163", "Alton Co…", false, []⟩,
  ⟨"164", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"165", "Gosselin…", false, []⟩,
  ⟨"166", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"167", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"168", "Police A…", false, ["Reg. 5 a…"]⟩,
  ⟨"169", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"17", "Industri…", false, []⟩,
  ⟨"170", "Income S…", false, ["Reg. 3 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

