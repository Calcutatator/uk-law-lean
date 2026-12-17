import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"244", "Sex Disc…", true, ["- spent"]⟩,
  ⟨"245", "Warble F…", false, ["Am. - 19…", "Arts. 7,…"]⟩,
  ⟨"246", "Agricult…", false, []⟩,
  ⟨"247", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"249", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"25", "Johne's …", true, ["- rev. 199…"]⟩,
  ⟨"250", "Roads (T…", true, ["- expired"]⟩,
  ⟨"251", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"253", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"254", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Fertilis…", false, ["Am. - 19…"]⟩,
  ⟨"256", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"257", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"258", "Social S…", false, []⟩,
  ⟨"259", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"26", "Pigs (Fe…", false, []⟩,
  ⟨"260", "Seven Sp…", true, ["- expired"]⟩,
  ⟨"261", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"263", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"264", "Petty Se…", false, []⟩,
  ⟨"265", "Petty Se…", false, []⟩,
  ⟨"266", "Petty Se…", false, []⟩,
  ⟨"267", "Petty Se…", false, []⟩,
  ⟨"268", "Local", true, []⟩,
  ⟨"269", "Artifici…", true, ["- spent"]⟩,
  ⟨"27", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"270", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"271", "Ulster S…", true, ["- rev. by …"]⟩,
  ⟨"272", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"273", "Milk Mar…", false, []⟩,
  ⟨"274", "Housing …", false, []⟩,
  ⟨"275", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"276", "Pensions…", false, []⟩,
  ⟨"277", "Pensions…", false, []⟩,
  ⟨"278", "Departme…", false, []⟩,
  ⟨"279", "Local", true, []⟩,
  ⟨"28", "Poultry …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded] := by decide +kernel

example : compare "243" "244" = .lt := by decide +kernel

