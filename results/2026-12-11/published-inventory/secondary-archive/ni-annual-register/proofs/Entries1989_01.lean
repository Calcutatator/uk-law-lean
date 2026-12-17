import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Ninth St…", false, []⟩,
  ⟨"136", "Former R…", false, []⟩,
  ⟨"137", "Social S…", false, []⟩,
  ⟨"138", "Lagansid…", false, []⟩,
  ⟨"139", "Income S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Sch. 1 r…"]⟩,
  ⟨"14", "Gweedore…", false, []⟩,
  ⟨"140", "Gaming M…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Gaming M…", true, []⟩,
  ⟨"142", "Gaming M…", true, []⟩,
  ⟨"143", "Not prin…", true, []⟩,
  ⟨"144", "Judicial…", false, ["- rev. wit…"]⟩,
  ⟨"145", "‘Pelican…", true, ["- rev. 200…"]⟩,
  ⟨"146", "Upper Ne…", false, []⟩,
  ⟨"147", "Willowba…", false, []⟩,
  ⟨"148", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Shore Cr…", false, []⟩,
  ⟨"150", "Roads (T…", false, []⟩,
  ⟨"151", "Housing …", false, []⟩,
  ⟨"152", "Preserva…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Royal Ul…", false, []⟩,
  ⟨"154", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Industri…", false, []⟩,
  ⟨"156", "Industri…", false, []⟩,
  ⟨"157", "Industri…", false, []⟩,
  ⟨"158", "Births, …", true, ["- rev. 199…"]⟩,
  ⟨"159", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"16", "Dunbar S…", false, []⟩,
  ⟨"160", "Royal Ul…", false, []⟩,
  ⟨"161", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"162", "Regulati…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"164", "Weights …", false, ["Art. 1 a…", "Art. 2 a…", "Art. 3 a…", "Art. 3A …", "Art. 4 r…", "Art. 5 a…", "Art. 5A …", "Art. 6 a…", "Art. 7 a…", "Sch. 1 a…", "Sch. A1 …"]⟩,
  ⟨"165", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"166", "Transit …", true, ["- rev. 199…"]⟩,
  ⟨"167", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"168", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"169", "Measurin…", true, ["- rev. 199…"]⟩,
  ⟨"17", "Springma…", false, []⟩,
  ⟨"170", "One-Way …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

