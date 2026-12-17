import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"56", "Director…", false, []⟩,
  ⟨"560", "Family P…", false, []⟩,
  ⟨"561", "Supreme …", false, []⟩,
  ⟨"562", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"563", "Comber R…", false, []⟩,
  ⟨"564", "Misuse o…", false, []⟩,
  ⟨"565", "Health a…", false, []⟩,
  ⟨"566", "Street W…", false, []⟩,
  ⟨"567", "Occupati…", false, []⟩,
  ⟨"568", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 6 m…", "Reg. 6 a…", "Reg. 7 m…", "Reg. 8 m…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Regs. 9,…", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…"]⟩,
  ⟨"569", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Reg. 4A …", "Reg. 4 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15A…", "Reg. 16 …", "Regs. 16…", "Reg. 17 …", "Reg. 29A…", "Sch. 3 a…"]⟩,
  ⟨"57", "Companie…", false, []⟩,
  ⟨"570", "Occupati…", false, ["Reg. 2 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 15 …"]⟩,
  ⟨"571", "Employme…", false, []⟩,
  ⟨"572", "Trunk Ro…", false, []⟩,
  ⟨"573", "Prohibit…", false, []⟩,
  ⟨"574", "Official…", true, ["- rev. 200…"]⟩,
  ⟨"575", "Bus Lane…", false, []⟩,
  ⟨"576", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"577", "Roads (S…", false, ["Art. 5 r…", "Sch. 2 r…"]⟩,
  ⟨"578", "Industri…", true, ["- rev. 202…"]⟩,
  ⟨"579", "Fair Emp…", true, ["- rev. 202…"]⟩,
  ⟨"58", "Control …", false, []⟩,
  ⟨"580", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"581", "Occupati…", true, ["- rev. SI …"]⟩,
  ⟨"582", "Social S…", false, []⟩,
  ⟨"583", "Bus Lane…", false, ["Arts. 2,…"]⟩,
  ⟨"584", "Salmonel…", true, ["- rev. 200…"]⟩,
  ⟨"585", "Brucello…", false, []⟩,
  ⟨"586", "Older Ca…", false, []⟩,
  ⟨"587", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"588", "Landfill…", false, []⟩,
  ⟨"589", "Medicine…", false, []⟩,
  ⟨"59", "Pneumoco…", false, []⟩,
  ⟨"590", "Fire Ser…", false, []⟩,
  ⟨"591", "Medicine…", false, []⟩,
  ⟨"6", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"60", "Road Tra…", false, []⟩,
  ⟨"61", "Companie…", false, []⟩,
  ⟨"62", "Statutor…", false, []⟩,
  ⟨"63", "Pharmace…", false, []⟩,
  ⟨"64", "Road Rac…", true, []⟩,
  ⟨"65", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"66", "Legal Ai…", true, ["- rev. 200…"]⟩,
  ⟨"67", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"68", "Gas (Des…", false, []⟩,
  ⟨"69", "Financia…", false, ["Sch. am.…"]⟩,
  ⟨"7", "Loading …", false, []⟩,
  ⟨"70", "Diary Pr…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Reg. 31 …", "Reg. 33 …", "Reg. 35 …", "Reg. 36 …", "Regs. 36…", "Reg. 38 …", "Reg. 39 …", "Sch. 2 a…"]⟩,
  ⟨"71", "Optical …", false, ["Reg. 6 r…"]⟩,
  ⟨"72", "Dental C…", false, []⟩,
  ⟨"73", "Employme…", false, []⟩
]
private def catalogueNumbers : List String := ["56", "560", "561", "562", "564", "565", "566", "567", "568", "569", "57", "570", "571", "574", "578", "579", "580", "581", "582", "584", "585", "586", "587", "588", "59", "590", "6", "60", "61", "62", "63", "65", "66", "67", "68", "69", "70", "71", "72", "73"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
