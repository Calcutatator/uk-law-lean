import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Level Cr…", false, []⟩,
  ⟨"244", "Level Cr…", false, []⟩,
  ⟨"245", "Rhone Ro…", false, []⟩,
  ⟨"246", "Lay Magi…", false, ["Art. 2 r…", "Art. 2 a…", "Sch. 5 a…"]⟩,
  ⟨"247", "Goods Ve…", false, []⟩,
  ⟨"248", "Specifie…", false, ["Sch am. …"]⟩,
  ⟨"249", "Movement…", false, []⟩,
  ⟨"25", "Taxis (W…", false, []⟩,
  ⟨"250", "Tullynac…", false, []⟩,
  ⟨"251", "Swanlinb…", false, []⟩,
  ⟨"252", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"254", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"255", "Foyle Ar…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6A …", "Sch. sub…"]⟩,
  ⟨"256", "Betting …", false, []⟩,
  ⟨"257", "Bookmaki…", true, ["- rev. 200…"]⟩,
  ⟨"258", "Bookmaki…", false, []⟩,
  ⟨"259", "Tribunal…", false, []⟩,
  ⟨"26", "Food (Ho…", true, ["- rev. 200…"]⟩,
  ⟨"260", "Local Go…", false, []⟩,
  ⟨"261", "Public I…", true, ["- rev. 200…"]⟩,
  ⟨"262", "Legal Ai…", false, []⟩,
  ⟨"263", "Companie…", false, []⟩,
  ⟨"264", "Medicine…", false, []⟩,
  ⟨"265", "Traffic …", false, []⟩,
  ⟨"266", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"267", "Justice …", false, []⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Goods Ve…", false, []⟩,
  ⟨"27", "Superann…", false, []⟩,
  ⟨"270", "Carlisle…", false, []⟩,
  ⟨"271", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"272", "Loading …", false, []⟩,
  ⟨"273", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Oakfield…", false, []⟩,
  ⟨"275", "Companie…", false, ["Sch. am.…"]⟩,
  ⟨"276", "Street W…", false, []⟩,
  ⟨"277", "Controll…", false, []⟩,
  ⟨"278", "Milk Mar…", false, []⟩,
  ⟨"279", "Bus Lane…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

