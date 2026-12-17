import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"199", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Land Reg…", true, ["- rev. 198…"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"200", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Pensions…", false, []⟩,
  ⟨"202", "No Recor…", true, []⟩,
  ⟨"203", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "Grasslan…", true, ["- rev. 198…"]⟩,
  ⟨"207", "Statutor…", false, []⟩,
  ⟨"208", "Not prin…", true, []⟩,
  ⟨"209", "Not prin…", true, []⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"211", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Local", true, []⟩,
  ⟨"214", "Not prin…", true, []⟩,
  ⟨"215", "Not prin…", true, []⟩,
  ⟨"216", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"217", "Rules of…", false, []⟩,
  ⟨"218", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Local", true, []⟩,
  ⟨"22", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"220", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Departme…", false, []⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Not prin…", true, []⟩,
  ⟨"225", "Not prin…", true, []⟩,
  ⟨"226", "Roads (S…", false, []⟩,
  ⟨"227", "Rates Am…", false, []⟩,
  ⟨"228", "Industri…", false, []⟩,
  ⟨"229", "Industri…", false, []⟩,
  ⟨"23", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"230", "Industri…", false, []⟩,
  ⟨"231", "Local", true, []⟩,
  ⟨"232", "Local", true, []⟩,
  ⟨"233", "Bulk Mil…", true, ["- spent"]⟩,
  ⟨"234", "Judgment…", false, []⟩,
  ⟨"235", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"237", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Game Bir…", true, ["- expired"]⟩,
  ⟨"239", "Suppleme…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"24", "Shirtmak…", false, ["Sch. 1 -…", "Sch. 2 -…"]⟩,
  ⟨"240", "Suppleme…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 a…"]⟩,
  ⟨"241", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Suppleme…", false, ["Reg. 1 a…", "Regs. 2,…", "Reg. 4 r…", "Sch. 1 r…"]⟩,
  ⟨"243", "Industri…", false, []⟩,
  ⟨"244", "Industri…", false, []⟩,
  ⟨"245", "Fertilis…", false, []⟩,
  ⟨"246", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Social S…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["199", "2", "200", "201", "203", "204", "206", "207", "210", "211", "212", "216", "217", "218", "22", "220", "221", "223", "226", "227", "228", "229", "23", "230", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
