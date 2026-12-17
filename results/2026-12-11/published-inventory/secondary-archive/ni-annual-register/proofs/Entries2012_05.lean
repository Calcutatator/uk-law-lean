import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Licensin…", false, []⟩,
  ⟨"280", "Food Hyg…", false, []⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "Road Rac…", true, []⟩,
  ⟨"283", "Public I…", false, ["- rev. 201…"]⟩,
  ⟨"284", "Jobseeke…", false, []⟩,
  ⟨"285", "Superann…", false, []⟩,
  ⟨"286", "Corporat…", false, []⟩,
  ⟨"287", "Waiting …", false, ["Art. 3 a…", "Sch. am.…"]⟩,
  ⟨"288", "On-Stree…", false, []⟩,
  ⟨"289", "Off-Stre…", false, []⟩,
  ⟨"29", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"290", "Parking …", false, ["Art. 1 a…", "Art. 6 a…", "Art. 7 a…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"291", "Road Rac…", true, []⟩,
  ⟨"292", "Social F…", false, []⟩,
  ⟨"293", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"294", "Pensions…", false, ["Sch. rev…"]⟩,
  ⟨"295", "Drumlin …", false, []⟩,
  ⟨"296", "A3 North…", false, []⟩,
  ⟨"297", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"298", "Taxis (B…", false, ["Art. 4 r…"]⟩,
  ⟨"299", "Marketin…", false, []⟩,
  ⟨"3", "Specifie…", false, []⟩,
  ⟨"30", "Ballydog…", false, []⟩,
  ⟨"300", "Road Rac…", true, []⟩,
  ⟨"301", "Labour R…", false, []⟩,
  ⟨"302", "Labour R…", false, ["Sch. am.…"]⟩,
  ⟨"303", "Trunk Ro…", false, []⟩,
  ⟨"304", "Private …", false, []⟩,
  ⟨"305", "Northern…", false, ["Sch. sub…"]⟩,
  ⟨"306", "Further …", false, ["Reg. 4 a…", "Sch. am.…"]⟩,
  ⟨"307", "Health (…", false, []⟩,
  ⟨"308", "Pharmacy…", false, []⟩,
  ⟨"309", "Council …", false, []⟩,
  ⟨"31", "North Ci…", false, []⟩,
  ⟨"310", "Council …", false, []⟩,
  ⟨"311", "Council …", false, []⟩,
  ⟨"312", "Council …", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Regs. 12…", "Regs. 14…"]⟩,
  ⟨"313", "Taxis (2…", false, []⟩,
  ⟨"314", "Tubercul…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

