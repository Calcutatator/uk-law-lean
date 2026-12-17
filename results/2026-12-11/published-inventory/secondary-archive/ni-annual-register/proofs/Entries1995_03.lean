import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"208", "Births, …", true, ["- rev. 199…"]⟩,
  ⟨"209", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"210", "Judicial…", false, []⟩,
  ⟨"211", "Welfare …", false, []⟩,
  ⟨"212", "One-Way …", false, []⟩,
  ⟨"213", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"214", "Lenamore…", false, []⟩,
  ⟨"215", "Rathfril…", false, []⟩,
  ⟨"216", "Sex Disc…", false, []⟩,
  ⟨"217", "Judgment…", true, ["- rev. 199…"]⟩,
  ⟨"218", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"22", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"220", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"221", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"222", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"223", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"224", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Insolven…", false, ["Appl. wi…", "Am. - 20…", "Pt. 3 su…", "Art. 3 a…", "Art. 4 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 10 …", "Art. 16 …", "Art. 18 …", "Art. 19 …", "Sch. 1 s…", "Sch. 1 m…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 s…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 3 a…", "Sch. 3 P…", "Sch. 4 m…", "Sch. 4 a…", "Sch. 5 m…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 m…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 7 m…", "Sch. 8 m…", "Sch. 8 s…", "Sch. 9 a…", "Sch. 9 F…", "Sch. 9, …", "Sch. 10 …"]⟩,
  ⟨"226", "Units of…", false, []⟩,
  ⟨"227", "Weights …", false, []⟩,
  ⟨"228", "Weights …", false, []⟩,
  ⟨"229", "Weights …", false, ["Sch. am.…"]⟩,
  ⟨"23", "Route U7…", false, []⟩,
  ⟨"230", "Weights …", false, []⟩,
  ⟨"231", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"232", "Traffic …", false, []⟩,
  ⟨"233", "Temporar…", true, []⟩,
  ⟨"234", "Deposits…", true, ["- rev. 201…"]⟩,
  ⟨"235", "Litter (…", false, []⟩,
  ⟨"236", "Dog Foul…", false, []⟩,
  ⟨"237", "Litter C…", false, []⟩,
  ⟨"238", "Litter C…", false, []⟩,
  ⟨"239", "Moorland…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Regs. 10…"]⟩,
  ⟨"24", "Route C2…", false, []⟩,
  ⟨"240", "Fair Emp…", false, ["Art. 2 a…", "Arts. 5,…"]⟩,
  ⟨"241", "Control …", false, []⟩,
  ⟨"242", "Housing …", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

