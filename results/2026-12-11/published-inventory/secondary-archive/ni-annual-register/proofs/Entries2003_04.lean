import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Infected…", true, ["- rev. 200…"]⟩,
  ⟨"244", "Welfare …", false, []⟩,
  ⟨"245", "Route U1…", false, []⟩,
  ⟨"246", "Fruithil…", false, []⟩,
  ⟨"247", "Morrows …", false, []⟩,
  ⟨"248", "Tirowen …", false, []⟩,
  ⟨"249", "Bangor (…", false, []⟩,
  ⟨"25", "Route B1…", false, []⟩,
  ⟨"250", "Groomspo…", false, []⟩,
  ⟨"251", "Ballycas…", false, []⟩,
  ⟨"252", "Rathlin …", false, []⟩,
  ⟨"253", "Audit an…", false, []⟩,
  ⟨"254", "Decision…", true, ["- rev. 200…"]⟩,
  ⟨"255", "Registra…", false, []⟩,
  ⟨"256", "Social S…", false, ["Reg. 2 r…", "Reg. 6 r…", "Reg. 12 …", "Reg. 17 …"]⟩,
  ⟨"257", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"258", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"259", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"26", "Granvill…", false, []⟩,
  ⟨"260", "Cycle Ro…", false, ["Art. 1 r…", "Arts. 2 …", "Art. 8 r…", "Sch. 2 a…", "Sch. 3 a…", "Schs. re…"]⟩,
  ⟨"261", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…"]⟩,
  ⟨"262", "Road Rac…", true, []⟩,
  ⟨"263", "Rules of…", false, []⟩,
  ⟨"264", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"265", "Justice …", false, []⟩,
  ⟨"266", "Bus Lane…", false, []⟩,
  ⟨"267", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"268", "Whole of…", false, []⟩,
  ⟨"269", "On-Stree…", false, []⟩,
  ⟨"27", "Bridge S…", false, []⟩,
  ⟨"270", "Housing …", false, []⟩,
  ⟨"271", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"272", "County C…", false, []⟩,
  ⟨"273", "Food Sup…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 12 …", "Schs. 1,…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"274", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 3ZA…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Sch. 2. …"]⟩,
  ⟨"275", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"276", "Statutor…", false, []⟩,
  ⟨"277", "Statutor…", true, ["- rev. 201…"]⟩,
  ⟨"278", "Urban Wa…", true, ["- rev. 200…"]⟩,
  ⟨"279", "Crown Co…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

