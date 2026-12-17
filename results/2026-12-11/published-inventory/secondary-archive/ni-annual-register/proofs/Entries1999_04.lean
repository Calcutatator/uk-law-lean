import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"244", "Misc. Fo…", false, ["Reg. 14 …"]⟩,
  ⟨"245", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"246", "Social S…", false, ["Art. 8 r…", "Art. 9 r…", "Art. 10 …", "Art. 11 …", "Art. 13 …"]⟩,
  ⟨"247", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"248", "Route C2…", false, []⟩,
  ⟨"249", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"25", "Criminal…", false, []⟩,
  ⟨"250", "Electric…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"252", "Misuse o…", false, []⟩,
  ⟨"253", "Back Str…", false, []⟩,
  ⟨"254", "Pharmace…", false, []⟩,
  ⟨"255", "Food (An…", true, ["- rev. 199…"]⟩,
  ⟨"256", "Civil Ev…", false, []⟩,
  ⟨"257", "Road Rac…", true, []⟩,
  ⟨"258", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 a…", "Sch. 1 a…", "Sch. 2 T…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"259", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"26", "Industri…", false, []⟩,
  ⟨"260", "Legal Ai…", false, []⟩,
  ⟨"261", "Animal F…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Court Fu…", false, []⟩,
  ⟨"263", "Tubercul…", false, ["Art. 2 a…", "Art. 4A …", "Art. 5 a…", "Art. 6A …", "Art. 10 …", "Art. 11 …", "Art. 11A…", "Art. 17 …"]⟩,
  ⟨"264", "Tubercul…", false, ["Sch. am.…"]⟩,
  ⟨"265", "Cattle I…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …"]⟩,
  ⟨"266", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Social S…", false, []⟩,
  ⟨"268", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"269", "Curricul…", false, []⟩,
  ⟨"27", "Street W…", false, []⟩,
  ⟨"270", "Curricul…", false, []⟩,
  ⟨"271", "Social S…", false, []⟩,
  ⟨"272", "Social S…", false, []⟩,
  ⟨"273", "One-Way …", false, []⟩,
  ⟨"274", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"276", "General …", true, ["- rev. 200…"]⟩,
  ⟨"277", "Unfair D…", false, []⟩,
  ⟨"278", "New Deal…", false, ["Sch. am.…"]⟩,
  ⟨"279", "Motor Ve…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

