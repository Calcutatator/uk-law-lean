import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"494", "Welfare …", false, []⟩,
  ⟨"495", "Beef Bon…", true, ["- rev. 200…"]⟩,
  ⟨"496", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"497", "Hill Liv…", false, []⟩,
  ⟨"498", "Country …", false, []⟩,
  ⟨"499", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Gaming (…", false, ["Reg. 2 r…"]⟩,
  ⟨"50", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"500", "Income S…", false, []⟩,
  ⟨"501", "Income S…", false, []⟩,
  ⟨"502", "Marketin…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 9 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 12 …"]⟩,
  ⟨"503", "Medicine…", false, []⟩,
  ⟨"504", "Prescrip…", false, []⟩,
  ⟨"51", "Social S…", false, []⟩,
  ⟨"52", "Employer…", false, []⟩,
  ⟨"53", "Townhall…", false, []⟩,
  ⟨"54", "Sturgeon…", false, []⟩,
  ⟨"55", "Wilson S…", false, []⟩,
  ⟨"56", "Family H…", false, []⟩,
  ⟨"57", "Plant Pr…", true, ["- rev. 199…"]⟩,
  ⟨"58", "Rates (A…", false, []⟩,
  ⟨"59", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"6", "Magistra…", false, []⟩,
  ⟨"60", "Health a…", false, []⟩,
  ⟨"61", "Family H…", false, ["Art. 1 a…", "Art. 2 a…", "Art. 2 r…", "Art. 4 a…", "Art. 6 r…", "Art. 9 r…", "Art. 14 …"]⟩,
  ⟨"62", "Magistra…", false, []⟩,
  ⟨"63", "Magistra…", false, []⟩,
  ⟨"64", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"65", "Statutor…", false, []⟩,
  ⟨"66", "Control …", false, []⟩,
  ⟨"67", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"68", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"69", "Lough Ne…", false, []⟩,
  ⟨"7", "Magistra…", false, ["Rule 18A…", "Rule 19 …", "Rule 21 …", "Sch. 1 F…", "Sch, 1 F…"]⟩,
  ⟨"70", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"71", "Health S…", false, []⟩,
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"74", "Route F1…", false, []⟩,
  ⟨"75", "Old Ross…", false, []⟩,
  ⟨"76", "Route A2…", false, []⟩,
  ⟨"77", "Motor Ve…", false, []⟩,
  ⟨"78", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"79", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Lower Li…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Fair Emp…", false, []⟩,
  ⟨"82", "Fair Emp…", false, []⟩,
  ⟨"83", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"84", "Weights …", false, ["Reg. 2 a…"]⟩,
  ⟨"85", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"86", "Rates (R…", false, []⟩,
  ⟨"87", "Social S…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["494", "495", "496", "497", "498", "499", "5", "50", "500", "501", "502", "51", "52", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "68", "69", "7", "70", "71", "72", "73", "77", "78", "79", "81", "82", "83", "84", "86", "87"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
