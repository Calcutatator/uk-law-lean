import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Armagh a…", true, ["- rev. 200…"]⟩,
  ⟨"352", "One-Way …", false, []⟩,
  ⟨"353", "Hannahst…", true, ["- rev. 201…"]⟩,
  ⟨"354", "Trade Un…", false, []⟩,
  ⟨"355", "Route U1…", false, []⟩,
  ⟨"356", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Optional…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"36", "Route A2…", false, []⟩,
  ⟨"360", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"361", "Travelli…", true, ["- rev. 199…"]⟩,
  ⟨"362", "Local Go…", false, ["Sch. am.…"]⟩,
  ⟨"363", "Local Go…", false, []⟩,
  ⟨"364", "Local Go…", false, []⟩,
  ⟨"365", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"366", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"367", "Income-R…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 8 r…"]⟩,
  ⟨"368", "Diseases…", false, []⟩,
  ⟨"369", "Bovine L…", false, []⟩,
  ⟨"37", "Route C1…", false, []⟩,
  ⟨"370", "Bovine L…", false, ["Sch. am.…"]⟩,
  ⟨"371", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"372", "Plant Pr…", false, ["- rev. wit…"]⟩,
  ⟨"373", "Road Rac…", true, []⟩,
  ⟨"374", "Route DR…", false, []⟩,
  ⟨"375", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"376", "Mosley P…", false, []⟩,
  ⟨"377", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"378", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"379", "Mines Mi…", true, ["- rev. 201…"]⟩,
  ⟨"38", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"380", "Conserva…", false, ["Pt. 4 ap…", "Pt. 4A i…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Regs. 3,…", "Reg. 3ZA…", "Reg. 4 a…", "Reg. 4 r…", "Regs. 6,…", "Regs. 8A…", "Reg. 8 r…", "Reg. 8A …", "Reg. 8C …", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 13 …", "Reg. 16 …", "Reg. 17 …", "Reg. 29 …", "Reg. 34 …", "Reg. 35 …", "Regs. 35…", "Reg. 36 …", "Reg. 36A…", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41A…", "Reg. 42 …", "Reg. 42A…", "Reg. 43 …", "Regs. 43…", "Reg. 44 …", "Reg. 45 …", "Regs. 45…", "Regs. 46…", "Reg. 48 …", "Regs. 49…", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 53 …", "Reg. 55 …", "Reg. 56 …", "Reg. 57 …", "Reg. 57A…", "Reg. 58 …", "Reg. 58A…", "Reg. 59 …", "Reg. 59A…", "Reg. 62 …", "Reg. 63 …", "Reg. 63A…", "Reg. 64 …", "Reg. 64A…", "Reg. 64B…", "Reg. 64C…", "Reg. 65 …", "Regs. 73…", "Reg. 74A…", "Regs. 75…", "Sch. 2 a…", "Sch. 3A …"]⟩,
  ⟨"381", "Arable A…", false, []⟩,
  ⟨"382", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"383", "Companie…", false, []⟩,
  ⟨"384", "Companie…", false, []⟩,
  ⟨"385", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"386", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"387", "Social F…", false, ["Reg. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

