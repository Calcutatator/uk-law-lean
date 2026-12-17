import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"526", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"527", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"528", "Children…", true, ["- rev. 200…"]⟩,
  ⟨"529", "Church R…", false, []⟩,
  ⟨"53", "Food (Mi…", false, ["Sch. rev…"]⟩,
  ⟨"530", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"531", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"532", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"533", "Newtownb…", false, []⟩,
  ⟨"534", "Pensions…", false, []⟩,
  ⟨"535", "Temporar…", true, []⟩,
  ⟨"536", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"537", "Housing …", false, ["Sch. Pts…"]⟩,
  ⟨"538", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"539", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"54", "Magistra…", false, []⟩,
  ⟨"540", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"541", "Child Su…", false, ["Appl. wi…", "Rev. wit…", "Reg. 1 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 23 …", "Reg. 24 …", "Reg. 46 …", "Reg. 49 …"]⟩,
  ⟨"542", "Motor Ve…", false, ["Pt. IVA …", "Reg. 2 a…", "Reg. 2A …", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …", "Reg. 14 …", "Reg. 16A…", "Reg. 16B…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 29A…", "Reg. 29D…", "Reg. 29B…", "Reg. 29C…", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 33A…", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Regs. 36…", "Reg. 36B…", "Reg. 37 …", "Reg. 37A…", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 47A…", "Reg. 47B…", "Reg. 47C…", "Reg. 47D…", "Reg. 47F…", "Reg. 47G…", "Reg. 47H…", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …", "Reg. 53A…", "Reg. 55 …", "Reg. 55A…", "Sch. 1 s…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 s…", "Sch. 4 a…", "Sch. 4 s…", "Sch. 4A …", "Sch. 6 a…", "Sch. 7 s…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 7A …", "Sch. 8 a…", "Sch. 9 a…", "Sch. 9A …", "Sch. 9B …", "Sch. 9C …", "Sch. 10 …", "Sch. 10A…", "Sch. 10B…", "Sch. 11 …"]⟩,
  ⟨"543", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"544", "Occupati…", false, []⟩,
  ⟨"545", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"546", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"547", "Employme…", false, []⟩,
  ⟨"548", "Hutchins…", false, []⟩,
  ⟨"549", "Disabili…", false, []⟩,
  ⟨"55", "Magistra…", false, []⟩,
  ⟨"550", "Control …", false, []⟩,
  ⟨"551", "Temporar…", true, []⟩,
  ⟨"552", "Control …", false, []⟩,
  ⟨"553", "Roads (S…", false, []⟩,
  ⟨"554", "Control …", false, []⟩,
  ⟨"555", "Traffic …", false, []⟩,
  ⟨"556", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"557", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"558", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"559", "Energy C…", false, []⟩,
  ⟨"56", "Magistra…", false, []⟩,
  ⟨"560", "Disabili…", false, []⟩,
  ⟨"561", "Disabili…", false, []⟩,
  ⟨"562", "Appointm…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"563", "Bovine P…", true, ["- rev. 199…"]⟩,
  ⟨"564", "Royal Ul…", false, ["Pt. VII …", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 m…", "Reg. 4A …", "Reg. 9 a…", "Reg. 16A…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 30 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 45 …", "Reg. 47A…", "Reg. 53 …", "Sch. 3 a…", "Sch. 4 r…", "Sch. 6 r…", "Sch. 8 a…", "Sch. 10 …", "Sch. 11 …", "Sch. 12 …"]⟩,
  ⟨"565", "Royal Ul…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["526", "527", "528", "53", "530", "531", "532", "534", "535", "536", "537", "538", "539", "54", "540", "541", "542", "543", "544", "545", "546", "547", "549", "55", "550", "552", "553", "554", "555", "556", "557", "558", "559", "56", "560", "561", "562", "563", "564", "565"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
