import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"181", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Local Ed…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Suppleme…", false, []⟩,
  ⟨"184", "National…", false, ["- spent"]⟩,
  ⟨"185", "Wild Bir…", false, []⟩,
  ⟨"186", "Warble F…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Agricult…", true, ["- spent"]⟩,
  ⟨"188", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Warble F…", true, ["- spent"]⟩,
  ⟨"191", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Salad Cr…", false, ["Am.- 196…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 r…", "Reg. 8A …", "Regs. 8,…"]⟩,
  ⟨"193", "National…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Registra…", true, ["- spent"]⟩,
  ⟨"196", "National…", true, ["- rev. 197…"]⟩,
  ⟨"197", "Superann…", false, []⟩,
  ⟨"198", "Superann…", false, []⟩,
  ⟨"199", "Movement…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Diseases…", true, ["- spent"]⟩,
  ⟨"200", "Mineral …", true, ["- rev. 201…"]⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Roads (S…", true, ["- rev. 198…"]⟩,
  ⟨"203", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Butter R…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"207", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"208", "Registra…", false, []⟩,
  ⟨"209", "Cattle H…", true, ["- supersed…"]⟩,
  ⟨"21", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"210", "Local", true, []⟩,
  ⟨"211", "National…", false, []⟩,
  ⟨"212", "Contract…", false, []⟩,
  ⟨"213", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"214", "National…", true, ["- spent"]⟩,
  ⟨"215", "National…", true, ["- rev. 196…"]⟩,
  ⟨"216", "National…", true, ["- spent"]⟩,
  ⟨"217", "National…", true, ["- rev. 196…"]⟩,
  ⟨"218", "National…", true, ["- rev. 196…"]⟩,
  ⟨"219", "National…", true, ["- spent"]⟩,
  ⟨"22", "Capital …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "195", "196", "197", "198", "199", "2", "20", "200", "202", "203", "204", "205", "206", "207", "208", "209", "21", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel
