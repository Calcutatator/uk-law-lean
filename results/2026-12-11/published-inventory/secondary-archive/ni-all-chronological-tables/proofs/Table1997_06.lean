import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"377", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"378", "Fertilis…", false, []⟩,
  ⟨"379", "Bovines …", true, ["- rev. 199…"]⟩,
  ⟨"38", "Personal…", false, []⟩,
  ⟨"380", "General …", true, ["- rev. 200…"]⟩,
  ⟨"381", "Pharmace…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 s…", "Reg. 4A …", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 12B…", "Reg. 12C…", "Reg. 13A…", "Reg. 14 …", "Reg. 16 …", "Reg. 18 …", "Sch. 2 P…", "Sch. 2 a…", "Sch. 2 r…", "Sch 3 am…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"382", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"383", "Motor Ve…", false, []⟩,
  ⟨"384", "Road Tra…", false, []⟩,
  ⟨"385", "Employme…", false, []⟩,
  ⟨"386", "Traffic …", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 14 …", "Reg. 21 …", "Reg. 25A…", "Reg. 25B…", "Reg. 30 …", "Reg. 32 …", "Reg. 33 …", "Reg. 37 …", "Reg. 37A…", "Reg. 38 …", "Reg. 38A…", "Reg. 40 …", "Reg. 43 …", "Reg. 44 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Schs. 3 …", "Sch. 4 a…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 7 P…", "Sch. 8 a…", "Sch. 8 r…", "Sch. 9 a…", "Sch. 12 …", "Sch. 15,…", "Sch. 16 …", "Sch. 17 …"]⟩,
  ⟨"387", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"388", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"389", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"39", "Personal…", false, ["Reg. 1 a…", "Reg. 1A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…"]⟩,
  ⟨"390", "Health a…", false, ["Regs. 22…"]⟩,
  ⟨"391", "Departme…", false, []⟩,
  ⟨"392", "Route C3…", false, []⟩,
  ⟨"393", "Ballymon…", false, []⟩,
  ⟨"394", "Route U5…", false, []⟩,
  ⟨"395", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"396", "Transpor…", true, ["- rev. 199…"]⟩,
  ⟨"397", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"399", "Educatio…", false, []⟩,
  ⟨"4", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"40", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"400", "Social S…", false, []⟩,
  ⟨"401", "Explosiv…", true, ["- rev. 199…"]⟩,
  ⟨"402", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"403", "Proceeds…", false, []⟩,
  ⟨"404", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"405", "Roads (S…", false, []⟩,
  ⟨"406", "Road Rac…", true, []⟩,
  ⟨"407", "Coates R…", false, []⟩,
  ⟨"408", "High Str…", false, []⟩,
  ⟨"409", "Pneumoco…", false, []⟩,
  ⟨"41", "Airports…", false, []⟩,
  ⟨"410", "Road Tra…", false, []⟩,
  ⟨"411", "Control …", false, []⟩,
  ⟨"412", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 7 r…"]⟩,
  ⟨"413", "Seeds (F…", true, ["- rev. 199…"]⟩,
  ⟨"414", "Route B4…", false, []⟩,
  ⟨"415", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"416", "Roads (S…", false, ["Sch. rev…", "Sch. am.…"]⟩,
  ⟨"417", "Social S…", false, ["Regs. 3,…"]⟩,
  ⟨"418", "Medicine…", false, []⟩,
  ⟨"419", "Prescrip…", false, []⟩,
  ⟨"42", "Royal Ul…", false, []⟩,
  ⟨"420", "Medicine…", false, []⟩,
  ⟨"421", "Food (Pi…", true, ["- rev. 200…"]⟩,
  ⟨"422", "Educatio…", false, ["Reg. 4 a…", "Regs. 5,…", "Sch. sub…"]⟩,
  ⟨"423", "Companie…", false, []⟩,
  ⟨"424", "Control …", true, ["- rev. 202…"]⟩,
  ⟨"425", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"426", "Child Su…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"428", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["377", "378", "379", "38", "380", "381", "382", "383", "385", "386", "387", "388", "39", "390", "391", "395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "409", "41", "410", "412", "413", "417", "42", "421", "422", "423", "425", "426", "427", "428"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
