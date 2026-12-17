import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Rules of…", false, []⟩,
  ⟨"244", "Educatio…", false, ["Reg. 2 r…"]⟩,
  ⟨"245", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"246", "Social S…", false, []⟩,
  ⟨"247", "Insolven…", false, []⟩,
  ⟨"248", "Foyle Ar…", true, ["- rev. 201…"]⟩,
  ⟨"249", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"25", "One - Wa…", false, []⟩,
  ⟨"250", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"252", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"254", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Jobseeke…", false, []⟩,
  ⟨"256", "Prescrip…", false, []⟩,
  ⟨"257", "Medicine…", false, []⟩,
  ⟨"258", "Medicine…", false, []⟩,
  ⟨"259", "Social F…", false, ["Reg. 1 r…", "Reg. 3 r…"]⟩,
  ⟨"26", "Route U1…", false, []⟩,
  ⟨"260", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Regs. 4,…", "Reg. 5 r…"]⟩,
  ⟨"261", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Stakehol…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 8 a…", "Reg. 10 …", "Regs. 10…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 14D…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 18A…", "Reg. 18B…", "Reg. 18C…", "Reg. 18E…", "Reg. 18F…", "Reg. 19 …", "Reg. 19A…", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"263", "Social S…", false, []⟩,
  ⟨"264", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"265", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"266", "Social S…", false, []⟩,
  ⟨"267", "Prison a…", false, []⟩,
  ⟨"268", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"269", "Road Rac…", true, []⟩,
  ⟨"27", "Class Si…", false, []⟩,
  ⟨"270", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"271", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"272", "Control …", false, []⟩,
  ⟨"273", "Control …", false, []⟩,
  ⟨"274", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"275", "East Bre…", false, []⟩,
  ⟨"276", "Route U1…", false, []⟩,
  ⟨"277", "Control …", false, []⟩,
  ⟨"278", "Magistra…", false, ["Rules 3,…", "Sch. am.…"]⟩,
  ⟨"279", "Magistra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

