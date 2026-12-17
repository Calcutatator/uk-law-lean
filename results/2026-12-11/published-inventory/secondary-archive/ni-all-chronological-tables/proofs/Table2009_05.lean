import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"341", "Social S…", false, []⟩,
  ⟨"342", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"343", "Public S…", false, []⟩,
  ⟨"344", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Rules of…", false, []⟩,
  ⟨"346", "Safeguar…", false, ["Art. 2 a…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Sch. am.…"]⟩,
  ⟨"347", "Transmis…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Feed (Sp…", true, ["- rev. 201…"]⟩,
  ⟨"349", "Rate Rel…", false, []⟩,
  ⟨"35", "Energy (…", false, []⟩,
  ⟨"350", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"351", "Larchwoo…", false, []⟩,
  ⟨"352", "Taxis (2…", false, []⟩,
  ⟨"353", "Game Pre…", false, []⟩,
  ⟨"354", "Wine Reg…", true, ["- rev. SI …"]⟩,
  ⟨"355", "Redpoll …", false, []⟩,
  ⟨"356", "Presumpt…", false, []⟩,
  ⟨"357", "Private …", false, []⟩,
  ⟨"358", "Public S…", false, []⟩,
  ⟨"359", "Groundwa…", false, []⟩,
  ⟨"36", "Police S…", false, []⟩,
  ⟨"360", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"361", "Environm…", false, ["Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"362", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"363", "Child Su…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"364", "Presumpt…", false, []⟩,
  ⟨"365", "Occupati…", false, ["Reg. 4 r…"]⟩,
  ⟨"366", "Further …", true, ["- rev. 201…"]⟩,
  ⟨"367", "Categori…", false, []⟩,
  ⟨"368", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"369", "Energy P…", false, []⟩,
  ⟨"37", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"370", "Educatio…", false, []⟩,
  ⟨"371", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"372", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"373", "Educatio…", false, ["Pt. 7 re…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 24 …", "Reg. 25 …", "Reg. 25A…", "Regs. 26…", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 45 …", "Reg. 46 …", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 50A…", "Reg. 53 …", "Reg. 57 …", "Reg. 59 …", "Reg. 61 …", "Reg. 62 …", "Reg. 63 …", "Reg. 64 …", "Reg. 65 …", "Reg. 66 …", "Reg. 67 …", "Reg. 68 …", "Reg. 69 …", "Reg. 70 …", "Reg. 71 …", "Reg. 72 …", "Reg. 74 …", "Reg. 75 …", "Reg. 76 …", "Reg. 78 …", "Reg. 78A…", "Reg. 81 …", "Reg. 83 …", "Reg. 89 …", "Reg. 91 …", "Reg. 96 …", "Reg. 99 …", "Reg. 99A…", "Reg. 100…", "Reg. 101…", "Reg. 102…", "Reg. 103…", "Reg. 104…", "Reg. 105…", "Reg. 106…", "Reg. 107…", "Reg. 108…", "Reg. 109…", "Reg. 110…", "Reg. 112…", "Reg. 113…", "Reg. 114…", "Reg. 115…", "Reg. 116…", "Reg. 117…", "Reg. 118…", "Reg. 119…", "Reg. 121…", "Reg. 122…", "Reg. 123…", "Reg. 124…", "Reg. 125…", "Reg. 126…", "Reg. 127…", "Reg. 129…", "Reg. 130…", "Reg. 131…", "Reg. 132…", "Reg. 133…", "Reg. 134…", "Reg. 135…", "Reg. 137…", "Reg. 138…", "Reg. 139…", "Reg. 140…", "Reg. 141…", "Reg. 144…", "Reg. 146…", "Reg. 148…", "Regs. 14…", "Reg. 149…", "Reg. 151…", "Reg. 152…", "Reg. 155…", "Reg. 156…", "Reg. 159…", "Sch. 2 a…", "Sch. 3 a…", "Schs. 3A…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 r…", "Sch. 6 a…"]⟩,
  ⟨"374", "Pensions…", false, []⟩,
  ⟨"375", "Rates (A…", false, []⟩,
  ⟨"376", "Water En…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 12 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 23 …", "Sch. 3 a…"]⟩,
  ⟨"377", "Material…", true, ["- rev. 201…"]⟩,
  ⟨"378", "Foyle Ar…", false, ["Reg. 78 …"]⟩,
  ⟨"379", "Foyle an…", false, []⟩,
  ⟨"38", "Safeguar…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Child Ma…", false, []⟩,
  ⟨"381", "Foyle an…", false, []⟩
]
private def catalogueNumbers : List String := ["341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "351", "352", "353", "354", "355", "356", "358", "359", "36", "360", "361", "362", "363", "364", "365", "366", "367", "369", "37", "370", "373", "374", "375", "376", "377", "378", "379", "38", "380", "381"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
