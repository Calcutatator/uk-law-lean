import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"136", "County C…", false, []⟩,
  ⟨"137", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"138", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"139", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Road Rac…", true, []⟩,
  ⟨"141", "Road Rac…", true, []⟩,
  ⟨"142", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"143", "Food Lab…", false, ["- rev. wit…"]⟩,
  ⟨"144", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"145", "Jobseeke…", false, ["Reg. 2 r…"]⟩,
  ⟨"146", "Protecti…", false, []⟩,
  ⟨"147", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"148", "Fair Emp…", false, ["Reg. 2 r…", "Reg. 15 …", "Sch. 1 s…"]⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Health S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"150", "Health a…", false, ["Sch. rev…"]⟩,
  ⟨"151", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"152", "Child Su…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 7 s…"]⟩,
  ⟨"153", "Control …", false, ["Arts. 4,…"]⟩,
  ⟨"154", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"155", "Northern…", false, []⟩,
  ⟨"156", "Action P…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"158", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"159", "Statutor…", false, []⟩,
  ⟨"16", "Health S…", true, ["- rev. 200…"]⟩,
  ⟨"160", "Measurin…", false, []⟩,
  ⟨"161", "Social S…", false, []⟩,
  ⟨"162", "Social S…", false, ["Appl. wi…", "Appl. - …", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3ZA…", "Reg. 3A …", "Reg. 3B …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 6 r…", "Reg. 6A …", "Reg. 6B …", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 7B …", "Reg. 7C …", "Reg. 8 a…", "Reg. 9A …", "Reg. 9ZA…", "Reg. 9ZB…", "Reg. 11A…", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 13A…", "Reg. 13B…", "Reg. 14 …", "Reg. 14A…", "Reg. 15A…", "Reg. 15B…", "Reg. 15C…", "Reg. 15D…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 30A…", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 36 …", "Reg. 38 …", "Reg. 38A…", "Reg. 39 …", "Regs. 39…", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Regs. 42…", "Reg. 44 …", "Reg. 45 …", "Reg. 45A…", "Reg. 46 …", "Regs. 46…", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Regs. 49…", "Reg. 51 …", "Reg. 53 …", "Regs. 53…", "Reg. 54 …", "Reg. 55 …", "Regs. 55…", "Reg. 56 …", "Reg. 57 …", "Reg. 57A…", "Regs. 57…", "Reg. 58 …", "Reg. 58A…", "Pt. V he…", "Pt. V ap…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …", "Sch. 2B …", "Sch. 2C …", "Sch. 2D …"]⟩,
  ⟨"163", "Road Rac…", true, []⟩,
  ⟨"164", "Road Rac…", true, []⟩,
  ⟨"165", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"166", "Charges …", true, ["- rev. 200…"]⟩,
  ⟨"167", "Child Su…", true, ["- rev. 201…"]⟩,
  ⟨"168", "Social S…", false, []⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "Health S…", false, []⟩,
  ⟨"170", "Motor Cy…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"171", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"172", "Agricult…", false, []⟩,
  ⟨"173", "Escape a…", true, ["- rev. 201…"]⟩,
  ⟨"174", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"175", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"176", "Police (…", false, []⟩,
  ⟨"177", "Trunk Ro…", false, []⟩,
  ⟨"178", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"179", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"18", "Medicine…", false, []⟩,
  ⟨"180", "Roads (S…", false, []⟩,
  ⟨"181", "Traffic …", false, []⟩,
  ⟨"182", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Medicine…", false, []⟩,
  ⟨"184", "Medicine…", false, []⟩,
  ⟨"185", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"186", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"188", "Pre-Scho…", false, []⟩
]
private def catalogueNumbers : List String := ["136", "137", "138", "139", "14", "142", "143", "144", "145", "146", "148", "149", "15", "150", "151", "152", "155", "156", "157", "158", "159", "16", "160", "161", "162", "165", "166", "167", "168", "17", "170", "171", "172", "173", "176", "182", "185", "186", "187", "188"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
