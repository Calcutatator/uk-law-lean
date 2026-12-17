import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"239", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"24", "Sea Fish…", false, []⟩,
  ⟨"240", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Level Cr…", false, ["Sch. 3 a…"]⟩,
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
  ⟨"279", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"28", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Footways…", true, ["- rev. 201…"]⟩,
  ⟨"281", "Social S…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["239", "24", "240", "241", "242", "243", "244", "246", "249", "25", "250", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "264", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "281"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
