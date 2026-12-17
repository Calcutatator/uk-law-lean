import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"244", "Agricult…", true, ["- rev. 198…"]⟩,
  ⟨"245", "Local", true, []⟩,
  ⟨"246", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Local", true, []⟩,
  ⟨"249", "Industri…", false, []⟩,
  ⟨"25", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"250", "Maintena…", true, ["- rev. 198…"]⟩,
  ⟨"251", "Local", true, []⟩,
  ⟨"252", "Pollutio…", true, ["- rev. 199…"]⟩,
  ⟨"253", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"254", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"255", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"256", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"257", "One-Way …", false, []⟩,
  ⟨"258", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"26", "Land Reg…", true, ["- rev. 198…"]⟩,
  ⟨"260", "European…", true, ["- rev. 199…"]⟩,
  ⟨"261", "Not prin…", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Local", true, []⟩,
  ⟨"264", "Industri…", false, []⟩,
  ⟨"265", "Local", true, []⟩,
  ⟨"266", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Industri…", false, []⟩,
  ⟨"269", "Chemical…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"270", "Traffic …", true, ["- spent"]⟩,
  ⟨"271", "Voluntar…", true, ["- rev. 199…"]⟩,
  ⟨"272", "Voluntar…", true, ["- rev. 199…"]⟩,
  ⟨"273", "North Co…", true, ["- spent"]⟩,
  ⟨"274", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Suppleme…", false, ["Am. - 19…"]⟩,
  ⟨"276", "Child Be…", false, []⟩,
  ⟨"277", "Social S…", false, []⟩,
  ⟨"278", "Social S…", false, ["Reg. 2 a…", "Reg. 3 r…"]⟩,
  ⟨"279", "Ulster S…", false, ["- rev. by …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

