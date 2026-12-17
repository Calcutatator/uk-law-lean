import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"244", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"245", "Bus Lane…", false, []⟩,
  ⟨"246", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"247", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"248", "Carriage…", false, ["Reg. 1 r…", "Reg. 2 a…", "Regs. 2 …", "Reg. 5 a…", "Regs. 7 …", "Reg. 8 a…", "Reg. 9 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Regs. 15…", "Reg. 17 …", "Regs. 18…", "Reg. 20 …", "Regs. 21…", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 25A…", "Regs. 26…", "Reg. 27 …", "Regs. 28…", "Schs. 1 …", "Sch. 1 T…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 P…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 a…", "Sch. 6 r…", "Sch. 7 P…", "Schs. 7 …", "Sch. 9A …", "Sch. 10 …", "Sch. 11 …", "Sch. 12 …"]⟩,
  ⟨"249", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"25", "One-Way …", false, []⟩,
  ⟨"250", "New Agha…", false, []⟩,
  ⟨"251", "Open-End…", false, ["- rev. 200…"]⟩,
  ⟨"252", "Welfare …", false, []⟩,
  ⟨"253", "Road Tra…", false, []⟩,
  ⟨"254", "Road Rac…", true, []⟩,
  ⟨"255", "Road Rac…", true, []⟩,
  ⟨"256", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"257", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Child Su…", true, ["- rev. 199…"]⟩,
  ⟨"259", "Royal Ul…", false, []⟩,
  ⟨"26", "Licensin…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"260", "Royal Ul…", false, []⟩,
  ⟨"261", "Royal Ul…", false, []⟩,
  ⟨"262", "Legal Ai…", false, []⟩,
  ⟨"263", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"264", "General …", true, ["- rev. 199…"]⟩,
  ⟨"265", "Rules of…", false, []⟩,
  ⟨"266", "Crown Co…", false, ["Rule 1 a…", "Rule 4 a…"]⟩,
  ⟨"267", "Criminal…", false, []⟩,
  ⟨"268", "Criminal…", false, []⟩,
  ⟨"269", "Deregula…", false, ["Applied …", "Sch. am.…"]⟩,
  ⟨"27", "Registra…", false, []⟩,
  ⟨"270", "Proceeds…", false, ["Schs. 1,…", "Schs. 2,…"]⟩,
  ⟨"271", "Register…", true, ["- rev. 200…"]⟩,
  ⟨"272", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"273", "Race Rel…", false, []⟩,
  ⟨"274", "Route B6…", false, []⟩,
  ⟨"275", "Divorce …", true, ["- rev. 200…"]⟩,
  ⟨"276", "Bridge S…", false, []⟩,
  ⟨"277", "Licensin…", false, []⟩,
  ⟨"278", "Magistra…", false, ["Rule 2 a…", "Rule 4 a…", "Rules 6,…", "Sch. am.…"]⟩,
  ⟨"279", "Road Tra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

