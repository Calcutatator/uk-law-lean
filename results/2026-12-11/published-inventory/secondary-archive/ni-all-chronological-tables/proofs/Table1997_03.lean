import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"228", "Route A2…", false, []⟩,
  ⟨"229", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Register…", false, []⟩,
  ⟨"230", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"231", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Road Rac…", true, []⟩,
  ⟨"234", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"235", "Public O…", false, []⟩,
  ⟨"236", "Health a…", false, []⟩,
  ⟨"237", "Road Rac…", true, []⟩,
  ⟨"238", "Roads (S…", false, ["Sch. rev…", "Sch. am.…"]⟩,
  ⟨"239", "One Way …", true, ["- rev. 201…"]⟩,
  ⟨"24", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Seeds (M…", false, ["Regs. re…"]⟩,
  ⟨"241", "Driving …", false, []⟩,
  ⟨"242", "Local Go…", true, ["- rev. 200…"]⟩,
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
  ⟨"271", "Register…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["229", "23", "230", "231", "232", "234", "235", "236", "24", "240", "241", "242", "243", "244", "246", "247", "248", "249", "25", "250", "251", "252", "253", "256", "257", "258", "259", "26", "260", "261", "262", "264", "265", "266", "267", "268", "269", "27", "270", "271"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
