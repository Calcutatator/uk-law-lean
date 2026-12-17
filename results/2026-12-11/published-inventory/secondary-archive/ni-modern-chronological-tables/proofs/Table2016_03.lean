import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"21", "Educatio…", false, []⟩,
  ⟨"210", "Road Rac…", true, []⟩,
  ⟨"211", "Educatio…", false, []⟩,
  ⟨"212", "Environm…", false, []⟩,
  ⟨"213", "Road Rac…", true, []⟩,
  ⟨"214", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"215", "Welfare …", false, []⟩,
  ⟨"216", "Universa…", false, ["Regs. mo…", "Table of…", "Pt. 5 ex…", "Pt. 6 ap…", "Reg. 2 r…", "Reg. 2 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 16 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 22A…", "Reg. 23 …", "Reg. 23A…", "Regs. 25…", "Reg. 25A…", "Reg. 25B…", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 42 …", "Reg. 45 …", "Reg. 47 …", "Reg. 53 …", "Reg. 54 …", "Reg. 54A…", "Reg. 55 …", "Reg. 57 …", "Reg. 58 …", "Reg. 62 …", "Reg. 63 …", "Reg. 64 …", "w/e 23/9…", "Reg. 66 …", "Reg. 68 …", "Reg. 69 …", "Reg. 71 …", "Reg. 76 …", "Reg. 77 …", "Reg. 79 …", "Reg. 80 …", "Reg. 80A…", "Reg. 81 …", "Reg. 82 …", "Reg. 83 …", "Reg. 88 …", "Reg. 89 …", "Reg. 90 …", "Reg. 96 …", "Reg. 97A…", "Reg. 97 …", "Reg. 98 …", "Reg. 99 …", "Reg. 100…", "Reg. 101…", "Reg. 104…", "Reg. 114…", "Reg. 115…", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 8 a…", "Sch. 9 a…", "Sch. 10 …", "Sch. 12 …"]⟩,
  ⟨"217", "Personal…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 14 …", "Reg. 15 …", "Reg. 15A…", "Reg. 23A…", "Reg. 23 …", "Reg. 23Z…", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 29 …", "Sch. 1 a…"]⟩,
  ⟨"218", "Jobseeke…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 35 …", "Reg. 41 …", "Reg. 42 …", "Reg. 45 …", "Reg. 46 …", "Regs. 45…", "Reg. 49 …", "Reg. 58 …", "Reg. 62 …", "Reg. 63 …", "Reg. 73 …"]⟩,
  ⟨"219", "Employme…", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 17 …", "Reg. 19 …", "Reg. 35 …", "Reg. 39 …", "Reg. 45 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 62 …", "Reg. 80 …", "Reg. 84 …", "Reg. 85 …", "Reg. 94 …", "Reg. 100…"]⟩,
  ⟨"22", "Bovine V…", false, []⟩,
  ⟨"220", "Jobseeke…", false, ["Regs. ap…", "Reg. 25 …", "Reg. 31A…", "Reg. 37 …", "Reg. 38 …", "Reg. 42 …", "Reg. 43 …", "Reg. 46 …", "Reg. 47 …", "Reg. 54 …", "Reg. 55 …", "Reg. 57A…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 6 a…"]⟩,
  ⟨"221", "Universa…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 12 …", "Reg. 17 …", "Reg. 26 …", "Reg. 33 …", "Reg. 35 …", "Sch. 1 a…", "Sch. 3 a…"]⟩,
  ⟨"222", "Universa…", false, ["Reg. 3 a…", "Reg. 4 m…", "Reg. 4 a…", "Sch. 1 a…"]⟩,
  ⟨"223", "Social S…", false, []⟩,
  ⟨"224", "Social S…", false, ["Art. 2 a…"]⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "Universa…", false, ["Pt. 2 am…", "Pt. 3 in…", "Pt. 4 in…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "w/e 27/1…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "w/e 22/7…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 8B …", "Reg. 8C …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 16 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 30 …", "Reg. 33 …", "Reg. 34 …", "Reg. 40 …", "Reg. 41 …", "Reg. 45 …", "Reg. 47 …", "Reg. 48 …", "Reg. 51 …", "Reg. 54 …", "Reg. 56 …", "Reg. 57 …", "Reg. 59 …", "Reg. 60 …", "w/e 23/9…", "Reg. 61 …", "Reg. 65 …", "Reg. 87 …", "Sch. ren…", "Sch. 1 a…", "Sch. 2 i…", "Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"227", "Personal…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 19 …"]⟩,
  ⟨"228", "Social S…", false, []⟩,
  ⟨"229", "Social S…", false, []⟩,
  ⟨"23", "Coroners…", false, []⟩,
  ⟨"230", "Housing …", false, []⟩,
  ⟨"231", "Road Rac…", true, []⟩,
  ⟨"232", "Road Rac…", true, []⟩,
  ⟨"233", "Jobseeke…", false, []⟩,
  ⟨"234", "Welfare …", false, []⟩,
  ⟨"235", "Social S…", false, []⟩,
  ⟨"236", "Universa…", false, ["Reg. 51 …"]⟩,
  ⟨"237", "Withdraw…", true, []⟩,
  ⟨"238", "Industri…", false, []⟩,
  ⟨"239", "Industri…", false, []⟩,
  ⟨"24", "Police P…", false, []⟩,
  ⟨"240", "Employme…", false, []⟩,
  ⟨"241", "Jobseeke…", false, ["Reg. 6 a…"]⟩,
  ⟨"242", "Posted W…", false, ["Reg. 3 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"243", "Industri…", false, []⟩,
  ⟨"244", "Seed Mar…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 22 …", "Reg. 26A…", "Reg. 27 …", "Reg. 31A…", "Regs. 33…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"245", "Proceeds…", false, []⟩,
  ⟨"246", "Withdraw…", true, []⟩,
  ⟨"247", "Justice …", false, []⟩
]
private def catalogueNumbers : List String := ["21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "238", "239", "24", "240", "241", "242", "243", "244", "245", "247"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
