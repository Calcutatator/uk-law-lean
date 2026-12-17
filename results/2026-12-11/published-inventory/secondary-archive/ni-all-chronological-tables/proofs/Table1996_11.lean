import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"566", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"567", "Educatio…", false, []⟩,
  ⟨"568", "Temporar…", false, []⟩,
  ⟨"569", "Statutor…", false, []⟩,
  ⟨"57", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"570", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"571", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"572", "Gaming a…", false, ["Reg. 4 r…", "Regs. 2,…"]⟩,
  ⟨"573", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"574", "Insolven…", false, ["Pt. 1A i…", "Pt. 1B i…", "Pt. 5 su…", "Pt. 5A i…", "Pt. 6 am…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3B …", "Regs. 5,…", "Reg. 9 s…", "Reg. 18 …", "Reg. 20 …", "Regs. 22…", "Reg. 24 …", "Regs. 38…", "Reg. 49A…", "Sch. 1 s…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"575", "Deeds of…", true, ["- rev. 202…"]⟩,
  ⟨"576", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"577", "Insolven…", false, []⟩,
  ⟨"578", "Maintena…", false, []⟩,
  ⟨"579", "Deregula…", true, ["- rev. 201…"]⟩,
  ⟨"58", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"580", "Plastic …", true, ["- rev. 199…"]⟩,
  ⟨"581", "Industri…", false, ["Reg. 1 a…", "Regs. 5,…"]⟩,
  ⟨"582", "Northern…", false, []⟩,
  ⟨"583", "Disabili…", false, []⟩,
  ⟨"584", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"585", "Occupati…", false, ["Contd. -…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …", "Reg. 3B …", "Reg. 3C …", "Reg. 3D …", "Reg. 4 a…", "Regs. 5,…", "Reg. 10 …", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"586", "Medicine…", false, []⟩,
  ⟨"587", "Temporar…", true, []⟩,
  ⟨"588", "Motor Ve…", false, []⟩,
  ⟨"589", "Temporar…", true, []⟩,
  ⟨"59", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"590", "Child Su…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 6 r…"]⟩,
  ⟨"591", "Diseases…", false, []⟩,
  ⟨"592", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"593", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"594", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"595", "Selectiv…", false, []⟩,
  ⟨"596", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"597", "Bovine P…", false, []⟩,
  ⟨"598", "Unfair A…", false, ["- rev. wit…"]⟩,
  ⟨"599", "Derrymac…", false, []⟩,
  ⟨"6", "Taxis (N…", false, ["Sch. am.…"]⟩,
  ⟨"60", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"600", "Connell …", false, []⟩,
  ⟨"601", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"602", "Control …", false, []⟩,
  ⟨"603", "Surface …", false, ["Reg. 8 r…"]⟩,
  ⟨"604", "Employme…", false, ["Reg. 3 a…", "Reg. 3 r…"]⟩,
  ⟨"605", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"606", "Environm…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["566", "567", "568", "569", "57", "570", "571", "572", "573", "574", "575", "576", "577", "578", "58", "580", "581", "582", "583", "584", "585", "588", "59", "590", "591", "592", "593", "594", "595", "596", "597", "598", "6", "60", "601", "602", "603", "604", "605", "606"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
