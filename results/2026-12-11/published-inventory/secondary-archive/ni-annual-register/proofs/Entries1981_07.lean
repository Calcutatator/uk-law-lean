import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"352", "Safety S…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"356", "Local", true, []⟩,
  ⟨"357", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"359", "Companie…", false, ["- rev. wit…"]⟩,
  ⟨"36", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"360", "Companie…", false, []⟩,
  ⟨"361", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Stock Ex…", false, []⟩,
  ⟨"363", "Social S…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"364", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"365", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"366", "Legal Ad…", false, ["Am.- 198…", "Regs. 1,…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 5,…", "Reg. 7 a…", "Reg. 7 r…", "Reg 7A i…", "Reg. 7A …", "Reg 7B i…", "Reg. 7B …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 8A …", "Regs. 9-…", "Reg. 10 …", "Reg. 11 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg 19A …", "Reg. 19A…", "Regs. 19…", "Regs. 20…", "Reg. 22 …", "Reg. 22A…", "Reg. 23 …", "Regs. 24…", "Reg. 27 …", "Reg. 28 …", "Sch. 1 a…", "Sch. 2 a…", "Schs, 1,…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 r…"]⟩,
  ⟨"367", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"369", "Suppleme…", false, ["Appl. wi…", "Am. - 19…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Regs. 7,…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 26 …", "Reg. 26A…", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Sch. 1 a…", "Sch. 2 r…", "Sch. 2 a…", "Sch. 2A …"]⟩,
  ⟨"37", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Suppleme…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"372", "Suppleme…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 16 …", "Reg. 19 …", "Reg. 21 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"373", "Suppleme…", false, ["Reg. 1 a…", "Reg. 1A …", "Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"374", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"375", "Social S…", false, []⟩,
  ⟨"376", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"377", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"378", "Prohibit…", false, []⟩,
  ⟨"379", "Superann…", false, []⟩,
  ⟨"38", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"380", "Local", true, []⟩,
  ⟨"381", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"382", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"383", "Alkali, …", false, []⟩,
  ⟨"384", "Local", true, []⟩,
  ⟨"385", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"387", "Public S…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

