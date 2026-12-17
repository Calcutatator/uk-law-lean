import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"43", "Police A…", false, []⟩,
  ⟨"430", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"431", "Victim S…", false, []⟩,
  ⟨"432", "Social S…", false, []⟩,
  ⟨"433", "Bus Lane…", false, ["Art. 2 a…", "Art. 3 r…"]⟩,
  ⟨"434", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"435", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"436", "Justice …", false, []⟩,
  ⟨"44", "Social S…", false, []⟩,
  ⟨"45", "Prohibit…", false, []⟩,
  ⟨"46", "Welfare …", false, ["Art. 5 a…"]⟩,
  ⟨"47", "Renewabl…", false, []⟩,
  ⟨"48", "Modern S…", false, []⟩,
  ⟨"49", "Working …", false, ["Reg. 2 a…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 43 …", "Reg. 44 …", "Reg. 44A…", "Reg. 45 …", "Reg. 49 …"]⟩,
  ⟨"5", "Animal F…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 14 …", "Reg. 18 …", "Reg. 30 …", "Sch. 1 a…"]⟩,
  ⟨"50", "Public S…", false, []⟩,
  ⟨"51", "Parking …", false, ["Art. 4 r…"]⟩,
  ⟨"52", "Parking …", false, []⟩,
  ⟨"53", "Parking …", false, []⟩,
  ⟨"54", "Animals …", false, ["Reg. 2 a…", "Reg. 18 …"]⟩,
  ⟨"55", "Benefit …", false, []⟩,
  ⟨"56", "Social S…", false, ["Pt. 3 am…", "Reg. 4 a…", "Reg. 6 a…"]⟩,
  ⟨"57", "Mental H…", false, []⟩,
  ⟨"58", "Criminal…", false, []⟩,
  ⟨"59", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"6", "Housing …", false, []⟩,
  ⟨"60", "Withdraw…", true, []⟩,
  ⟨"61", "Human Tr…", false, []⟩,
  ⟨"62", "Withdraw…", true, []⟩,
  ⟨"63", "Social S…", false, []⟩,
  ⟨"64", "Proceeds…", true, ["- rev. 202…"]⟩,
  ⟨"65", "Proceeds…", true, ["- rev. 202…"]⟩,
  ⟨"66", "Proceeds…", true, ["- rev. 202…"]⟩,
  ⟨"67", "Social S…", false, []⟩,
  ⟨"68", "Pensions…", false, []⟩,
  ⟨"69", "Rates (A…", true, ["- rev. 202…"]⟩,
  ⟨"7", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 11 …", "Art. 12 …", "Sch. 2 s…"]⟩,
  ⟨"70", "Superann…", false, []⟩,
  ⟨"71", "Public S…", true, ["- rev. 201…"]⟩,
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Train Dr…", false, []⟩,
  ⟨"74", "Damages …", false, []⟩
]
private def catalogueNumbers : List String := ["43", "430", "431", "432", "433", "434", "435", "436", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "61", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
