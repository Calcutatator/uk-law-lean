import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "River La…", false, []⟩,
  ⟨"244", "Rate Rel…", false, []⟩,
  ⟨"245", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"246", "Bee Dise…", false, ["Art. 11 …", "Art. 12 …"]⟩,
  ⟨"247", "Art. 15 …", false, ["Offshore…", "Regs. am…", "Reg. 2 a…", "Reg. 4 a…", "Regs. 6,…", "Reg. 14 …", "Reg. 27 …", "Sch. 1 r…", "Sch. 2 a…", "Sch. 10 …"]⟩,
  ⟨"248", "Disabili…", false, []⟩,
  ⟨"249", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Special …", false, []⟩,
  ⟨"250", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"251", "Plant Pr…", false, ["Reg. 3 r…"]⟩,
  ⟨"252", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"253", "Roads (S…", true, ["- rev. 201…"]⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "Lands Tr…", true, ["- rev 2008…"]⟩,
  ⟨"256", "Roads (C…", false, ["Sch. 2 a…"]⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Landfill…", false, []⟩,
  ⟨"259", "Salaries…", false, []⟩,
  ⟨"26", "Pensions…", false, []⟩,
  ⟨"260", "Whole of…", false, []⟩,
  ⟨"261", "Equality…", false, []⟩,
  ⟨"262", "Jobseeke…", false, []⟩,
  ⟨"263", "Social S…", false, []⟩,
  ⟨"264", "Travelli…", false, []⟩,
  ⟨"265", "Air Qual…", true, ["- rev. 201…"]⟩,
  ⟨"266", "Housing …", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"267", "Trunk Ro…", false, []⟩,
  ⟨"268", "Road Rac…", true, []⟩,
  ⟨"269", "Health a…", false, []⟩,
  ⟨"27", "Less Fav…", false, ["Regs. 5,…", "Regs. 14…", "Reg. 24 …"]⟩,
  ⟨"270", "Loading …", false, ["Art. 4 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"271", "Pig Carc…", true, ["- rev. 201…"]⟩,
  ⟨"272", "Sulphur …", false, ["Reg. 2 s…", "Reg. 2 a…", "Reg. 4 s…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 s…", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"273", "Phosphor…", true, ["- rev. 201…"]⟩,
  ⟨"274", "Foyle Ar…", false, []⟩,
  ⟨"275", "Foyle Ar…", false, []⟩,
  ⟨"276", "Foyle Ar…", false, []⟩,
  ⟨"277", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"278", "Foyle Ar…", false, []⟩,
  ⟨"279", "Transpor…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

