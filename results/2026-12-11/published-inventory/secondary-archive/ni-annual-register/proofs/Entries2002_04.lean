import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"244", "Fair Emp…", false, []⟩,
  ⟨"245", "Industri…", false, []⟩,
  ⟨"246", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"247", "Child Su…", false, []⟩,
  ⟨"248", "Controll…", true, ["- rev. 201…"]⟩,
  ⟨"249", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Welfare …", false, ["Reg. 2 r…"]⟩,
  ⟨"250", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Grounds …", false, []⟩,
  ⟨"252", "Property…", false, []⟩,
  ⟨"253", "Trustee …", false, []⟩,
  ⟨"254", "Social S…", false, []⟩,
  ⟨"255", "County C…", false, []⟩,
  ⟨"256", "Motor Ve…", false, []⟩,
  ⟨"257", "Seeds (F…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Police S…", false, []⟩,
  ⟨"259", "Welfare …", false, []⟩,
  ⟨"26", "Rates (R…", false, []⟩,
  ⟨"260", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 5 a…", "Reg. 11 …", "Reg. 11A…"]⟩,
  ⟨"261", "Insolven…", false, []⟩,
  ⟨"262", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"263", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"264", "Food for…", true, ["- rev. 200…"]⟩,
  ⟨"265", "Students…", true, ["- rev. 200…"]⟩,
  ⟨"266", "General …", true, ["- rev. 200…"]⟩,
  ⟨"267", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"268", "Stakehol…", false, []⟩,
  ⟨"269", "Plant He…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"270", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"271", "Controll…", false, ["Regs. mo…", "Reg. 1 a…", "Reg. 2 a…", "Regs 2 -…", "Reg. 33 …"]⟩,
  ⟨"272", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"273", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"274", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Social S…", false, []⟩,
  ⟨"276", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"277", "Cycle Tr…", false, []⟩,
  ⟨"278", "Bovines …", true, ["- rev. 200…"]⟩,
  ⟨"279", "Occupati…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

