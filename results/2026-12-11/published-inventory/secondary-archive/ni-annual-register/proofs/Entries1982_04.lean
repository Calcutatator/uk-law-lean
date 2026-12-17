import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Industri…", false, []⟩,
  ⟨"244", "Industri…", false, []⟩,
  ⟨"245", "Fertilis…", false, []⟩,
  ⟨"246", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"248", "Child Be…", false, []⟩,
  ⟨"249", "Employme…", false, []⟩,
  ⟨"25", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"250", "Employme…", false, []⟩,
  ⟨"251", "Employme…", false, []⟩,
  ⟨"252", "Employme…", false, []⟩,
  ⟨"253", "Conduct …", false, ["- rev. wit…"]⟩,
  ⟨"254", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"255", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"256", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"257", "Emulsifi…", true, ["- rev. 198…"]⟩,
  ⟨"258", "Miscella…", true, ["- rev. 199…"]⟩,
  ⟨"259", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"260", "Not prin…", true, []⟩,
  ⟨"261", "Social S…", false, []⟩,
  ⟨"262", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"263", "Statutor…", false, ["Am. -198…", "Appl. wi…", "Reg. 1 a…", "Reg. 2A …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Regs. 9A…", "Reg. 9B …", "Reg. 9C …", "Reg. 13 …", "Reg. 13A…", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 20 …", "Reg. 21A…", "Reg. 22 …", "Sch. ins…", "Sch. am.…", "Sch. ren…", "Sch. 1 a…", "Sch. 2 i…"]⟩,
  ⟨"264", "Herring …", true, ["- rev. 198…"]⟩,
  ⟨"265", "Not prin…", true, []⟩,
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"268", "Animals …", true, ["- rev. 198…"]⟩,
  ⟨"269", "Prohibit…", false, ["Sch. rev…"]⟩,
  ⟨"27", "One-Way …", false, []⟩,
  ⟨"270", "Prohibit…", false, []⟩,
  ⟨"271", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Social S…", false, []⟩,
  ⟨"273", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"275", "Local", true, []⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Local", true, []⟩,
  ⟨"278", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Medicine…", false, ["Reg. 3 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

