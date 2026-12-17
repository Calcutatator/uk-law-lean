import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"142", "Health a…", false, []⟩,
  ⟨"143", "Donaghad…", false, ["- rev. wit…"]⟩,
  ⟨"144", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"145", "Occupati…", false, []⟩,
  ⟨"146", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"147", "Welform …", false, ["Art. 3 r…"]⟩,
  ⟨"148", "Extinqui…", false, []⟩,
  ⟨"149", "B2 Silve…", false, []⟩,
  ⟨"15", "New NAV …", false, []⟩,
  ⟨"150", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"151", "Bus Lane…", false, []⟩,
  ⟨"152", "Roads (S…", false, ["Sch. 2 a…", "Sch. 3 r…"]⟩,
  ⟨"153", "Valuatio…", false, []⟩,
  ⟨"154", "District…", false, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Court Fu…", false, []⟩,
  ⟨"157", "Road Rac…", true, []⟩,
  ⟨"158", "One-Way …", false, []⟩,
  ⟨"159", "Sex Disc…", false, []⟩,
  ⟨"16", "Jobseeke…", false, []⟩,
  ⟨"160", "Waste Ma…", false, []⟩,
  ⟨"161", "Companie…", false, []⟩,
  ⟨"162", "Road Rac…", true, ["- rev. 200…"]⟩,
  ⟨"163", "Health a…", false, []⟩,
  ⟨"164", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Road Rac…", true, []⟩,
  ⟨"167", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Social S…", false, []⟩,
  ⟨"17", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"170", "Energy P…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 r…", "Reg. 7 i…", "Reg. 8 a…", "Reg. 8A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 25 …", "Reg. 25A…", "Reg. 27A…", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 40 …", "Reg. 42 …", "Reg. 43 …"]⟩,
  ⟨"171", "Specifie…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 7,…", "Reg. 8 s…", "Reg. 8 r…"]⟩,
  ⟨"172", "Organic …", false, ["- rev. wit…"]⟩,
  ⟨"173", "Antivill…", false, []⟩,
  ⟨"174", "Countrys…", false, ["- rev. wit…"]⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"177", "Special …", false, []⟩,
  ⟨"178", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"179", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"18", "Waste Ma…", false, []⟩,
  ⟨"180", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"181", "Road Rac…", true, []⟩,
  ⟨"182", "Bann Roa…", false, []⟩,
  ⟨"183", "Fish Hea…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Unlicens…", false, []⟩,
  ⟨"186", "Financia…", false, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"189", "Olive Oi…", true, ["- rev. SI2…"]⟩,
  ⟨"19", "Disabili…", false, []⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Whole of…", false, []⟩,
  ⟨"192", "European…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Registra…", false, ["- rev. wit…"]⟩,
  ⟨"194", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"195", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"196", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Avian In…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["142", "143", "144", "145", "146", "147", "15", "153", "154", "156", "159", "16", "160", "161", "163", "167", "169", "17", "170", "171", "172", "174", "177", "178", "179", "18", "183", "184", "185", "186", "188", "189", "19", "191", "192", "193", "194", "195", "196", "197"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
