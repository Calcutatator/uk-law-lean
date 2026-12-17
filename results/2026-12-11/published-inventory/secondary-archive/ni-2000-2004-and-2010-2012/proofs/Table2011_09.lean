import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"423", "Drumnabr…", false, []⟩,
  ⟨"424", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"425", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"426", "Shipquay…", false, []⟩,
  ⟨"427", "Employer…", true, ["- rev. 201…"]⟩,
  ⟨"428", "Criminal…", false, []⟩,
  ⟨"429", "Less Fav…", false, []⟩,
  ⟨"43", "Rates Re…", false, []⟩,
  ⟨"430", "Welfare …", false, []⟩,
  ⟨"431", "Social S…", false, []⟩,
  ⟨"432", "Motor Ve…", false, []⟩,
  ⟨"433", "Road Tra…", false, []⟩,
  ⟨"434", "Social S…", false, []⟩,
  ⟨"435", "NI Poult…", true, ["- rev. 201…"]⟩,
  ⟨"436", "NI Poult…", false, ["Art. 2 a…", "Sch. am.…"]⟩,
  ⟨"437", "Zoonoses…", false, []⟩,
  ⟨"438", "Trade in…", false, ["Pt. 2 am…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Regs. 20…", "Reg. 20 …", "Regs. 22…", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 34A…", "Reg. 35 …", "Reg. 35A…", "Reg. 36 …", "Reg. 38 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"439", "Roads (S…", false, []⟩,
  ⟨"44", "Departme…", false, []⟩,
  ⟨"440", "Non-Comm…", false, ["Pt. 2A i…", "Art. 2 a…", "Art. 2 r…", "Art. 3 s…", "Art. 5 r…", "Art. 5 a…", "Art. 6 a…", "Art. 9 a…", "Art. 11 …", "Art. 12 …", "Art. 13 …", "Art. 15 …"]⟩,
  ⟨"441", "Pensions…", false, []⟩,
  ⟨"442", "Medicine…", false, []⟩,
  ⟨"45", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"46", "Reportin…", false, []⟩,
  ⟨"47", "Fruit Ju…", true, ["- rev. 201…"]⟩,
  ⟨"48", "Official…", false, []⟩,
  ⟨"49", "Road Veh…", false, ["Reg. 4 a…"]⟩,
  ⟨"5", "Public H…", false, []⟩,
  ⟨"50", "Police S…", false, []⟩,
  ⟨"51", "Housing …", false, ["Reg. 4 r…"]⟩,
  ⟨"52", "Social S…", false, []⟩,
  ⟨"53", "Natural …", false, ["- rev. wit…"]⟩,
  ⟨"54", "Introduc…", false, []⟩,
  ⟨"55", "Misuse o…", false, []⟩,
  ⟨"56", "Departme…", false, []⟩,
  ⟨"57", "Rates (H…", false, []⟩,
  ⟨"58", "County C…", false, []⟩,
  ⟨"59", "Magistra…", false, []⟩,
  ⟨"6", "Public H…", false, []⟩,
  ⟨"60", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["423", "424", "425", "426", "427", "428", "429", "43", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "44", "440", "441", "442", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
