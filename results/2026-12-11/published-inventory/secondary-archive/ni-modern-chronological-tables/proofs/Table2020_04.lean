import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"251", "Posted W…", false, []⟩,
  ⟨"252", "Regulati…", true, ["- rev. 202…"]⟩,
  ⟨"253", "Health P…", false, []⟩,
  ⟨"254", "Health P…", false, []⟩,
  ⟨"255", "Health P…", false, []⟩,
  ⟨"256", "Health P…", false, []⟩,
  ⟨"257", "Parking …", false, []⟩,
  ⟨"258", "Killyval…", false, []⟩,
  ⟨"259", "Roads (S…", false, []⟩,
  ⟨"26", "Pneumoco…", false, []⟩,
  ⟨"260", "Roads (S…", false, []⟩,
  ⟨"261", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"262", "Financia…", false, []⟩,
  ⟨"263", "Parking …", false, []⟩,
  ⟨"264", "Parking …", false, []⟩,
  ⟨"265", "Seagoe I…", false, []⟩,
  ⟨"266", "Roads (S…", false, []⟩,
  ⟨"267", "Food Hyg…", false, []⟩,
  ⟨"268", "Pesticid…", false, []⟩,
  ⟨"269", "Genetica…", false, []⟩,
  ⟨"27", "Social S…", false, []⟩,
  ⟨"270", "Parking …", false, []⟩,
  ⟨"271", "Mount Pl…", false, []⟩,
  ⟨"272", "Organic …", false, []⟩,
  ⟨"273", "A26 Cran…", false, []⟩,
  ⟨"274", "Health P…", false, []⟩,
  ⟨"275", "Health P…", false, []⟩,
  ⟨"276", "Port Ser…", false, []⟩,
  ⟨"277", "Railways…", false, []⟩,
  ⟨"278", "Health P…", false, []⟩,
  ⟨"279", "Gas (Int…", false, ["Reg. 7 r…", "Reg. 12 …"]⟩,
  ⟨"28", "Pension …", false, ["Art. 2 r…"]⟩,
  ⟨"280", "Administ…", false, []⟩,
  ⟨"281", "Employme…", false, []⟩,
  ⟨"282", "Bus Oper…", false, []⟩,
  ⟨"283", "Occupati…", false, []⟩,
  ⟨"284", "Waste (A…", false, []⟩,
  ⟨"285", "Waste (C…", false, []⟩,
  ⟨"286", "Food (Mi…", false, []⟩,
  ⟨"287", "Health P…", false, []⟩
]
private def catalogueNumbers : List String := ["251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
