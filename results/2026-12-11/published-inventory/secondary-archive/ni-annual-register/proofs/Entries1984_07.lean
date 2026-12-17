import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"352", "Cheese (…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Misuse o…", false, []⟩,
  ⟨"354", "Rules of…", false, []⟩,
  ⟨"355", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Social S…", false, []⟩,
  ⟨"357", "Taxis (A…", false, []⟩,
  ⟨"358", "Route DR…", false, []⟩,
  ⟨"359", "Music Ha…", false, []⟩,
  ⟨"36", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"360", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"361", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"363", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"364", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"365", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"366", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"367", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Building…", false, []⟩,
  ⟨"369", "Fees (In…", false, []⟩,
  ⟨"37", "Route IN…", false, []⟩,
  ⟨"370", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"371", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Social S…", false, []⟩,
  ⟨"373", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"374", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"375", "Suppleme…", false, []⟩,
  ⟨"376", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"377", "Social S…", false, []⟩,
  ⟨"378", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"38", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"380", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"381", "Social S…", false, []⟩,
  ⟨"382", "Social S…", false, ["Reg. 2 r…", "Reg. 4 a…"]⟩,
  ⟨"383", "Harvey S…", false, []⟩,
  ⟨"384", "Restrict…", false, []⟩,
  ⟨"385", "Coolmill…", false, []⟩,
  ⟨"386", "Trunk Ro…", false, []⟩,
  ⟨"387", "Glasvey …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

