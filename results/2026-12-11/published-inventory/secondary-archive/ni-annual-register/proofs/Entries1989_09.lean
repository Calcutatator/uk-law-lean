import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Social S…", false, []⟩,
  ⟨"424", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"425", "Route UR…", false, []⟩,
  ⟨"426", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Social S…", false, []⟩,
  ⟨"428", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩,
  ⟨"429", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"43", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"430", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Mullanst…", false, []⟩,
  ⟨"432", "Royal Ul…", false, []⟩,
  ⟨"433", "Matrimon…", false, ["- rev. wit…"]⟩,
  ⟨"434", "Eglinton…", true, ["- rev. 201…"]⟩,
  ⟨"435", "Black's …", false, []⟩,
  ⟨"436", "Fair Emp…", false, ["- rev. wit…"]⟩,
  ⟨"437", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"438", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"439", "Dogs (Li…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Roads (T…", true, []⟩,
  ⟨"440", "Road Ser…", false, ["Reg. 10 …"]⟩,
  ⟨"441", "Police a…", false, []⟩,
  ⟨"442", "Northern…", false, []⟩,
  ⟨"443", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"444", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"445", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"446", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"447", "Fair Emp…", false, ["- rev. wit…"]⟩,
  ⟨"448", "Meat (St…", true, ["- rev. 199…"]⟩,
  ⟨"449", "Former R…", false, []⟩,
  ⟨"45", "Register…", false, []⟩,
  ⟨"450", "Catherin…", false, []⟩,
  ⟨"451", "Coolderr…", false, []⟩,
  ⟨"452", "Route C7…", false, []⟩,
  ⟨"453", "Judgment…", false, []⟩,
  ⟨"454", "General …", true, ["- rev. 199…"]⟩,
  ⟨"455", "Fife Str…", false, []⟩,
  ⟨"456", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"457", "Firearms…", false, []⟩,
  ⟨"458", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Sheep An…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

