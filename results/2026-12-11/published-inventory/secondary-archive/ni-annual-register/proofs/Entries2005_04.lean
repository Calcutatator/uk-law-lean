import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Criminal…", false, []⟩,
  ⟨"244", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"245", "Educatio…", false, []⟩,
  ⟨"246", "Educatio…", false, []⟩,
  ⟨"247", "Movilla …", false, []⟩,
  ⟨"248", "Motor Ha…", true, ["- rev. 200…"]⟩,
  ⟨"249", "Motor Ve…", false, []⟩,
  ⟨"25", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"250", "Road Rac…", true, []⟩,
  ⟨"251", "The Road…", false, ["Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"252", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"253", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"254", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"255", "M2 Impro…", false, ["Pt. 3 mo…", "Art. 9 r…", "Art. 9 a…", "Art. 226…", "Sch. 6 a…", "Sch. 6 m…"]⟩,
  ⟨"256", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"257", "Loading …", false, []⟩,
  ⟨"258", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"259", "Street W…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"26", "Weights …", false, []⟩,
  ⟨"260", "Urban Cl…", false, ["- rev. 201…"]⟩,
  ⟨"261", "Old Coac…", false, ["Reg. 16 …"]⟩,
  ⟨"262", "Road Rac…", true, []⟩,
  ⟨"263", "Road Tra…", false, []⟩,
  ⟨"264", "Artifici…", false, []⟩,
  ⟨"265", "Plant He…", false, []⟩,
  ⟨"266", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"267", "Public A…", false, ["Byelaw. …", "Sch. am.…"]⟩,
  ⟨"268", "Countrys…", true, ["- rev. 200…"]⟩,
  ⟨"269", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"27", "Weighing…", false, ["Reg. 3 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Sch. 3 a…"]⟩,
  ⟨"270", "Public S…", false, []⟩,
  ⟨"271", "Genetica…", false, ["Reg. 2 a…"]⟩,
  ⟨"272", "Genetica…", false, []⟩,
  ⟨"273", "Road Rac…", true, []⟩,
  ⟨"274", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Rabies (…", false, ["- rev. 201…"]⟩,
  ⟨"276", "Environm…", false, ["Art. 2 a…", "Sch. 4 i…"]⟩,
  ⟨"277", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"278", "Informat…", false, []⟩,
  ⟨"279", "Work at …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 8A …", "Reg. 14A…", "Sch. 6 a…", "Sch. 9 r…", "Sch. 10 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

