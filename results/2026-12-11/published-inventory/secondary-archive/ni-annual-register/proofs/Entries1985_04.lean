import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"244", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"245", "Northern…", false, []⟩,
  ⟨"246", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"247", "Social S…", false, []⟩,
  ⟨"248", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"249", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"25", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"250", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"251", "Medicine…", false, []⟩,
  ⟨"252", "Driving …", true, ["- rev. 198…"]⟩,
  ⟨"253", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"254", "Royal Ul…", false, []⟩,
  ⟨"255", "Ulster S…", false, []⟩,
  ⟨"256", "Social S…", false, []⟩,
  ⟨"257", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"258", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"26", "Coar's L…", false, []⟩,
  ⟨"260", "Social S…", false, ["Regs. 2,…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"261", "Educatio…", false, []⟩,
  ⟨"262", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"264", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"266", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Pensions…", false, []⟩,
  ⟨"269", "Magistra…", false, []⟩,
  ⟨"27", "Taxis (B…", false, []⟩,
  ⟨"270", "St. Kild…", false, []⟩,
  ⟨"271", "Route DR…", false, []⟩,
  ⟨"272", "Mc Cavan…", false, []⟩,
  ⟨"273", "Ionising…", false, ["Rev. wit…", "Reg. 27 …"]⟩,
  ⟨"274", "McCandle…", false, []⟩,
  ⟨"275", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"276", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"277", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Unfair D…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

