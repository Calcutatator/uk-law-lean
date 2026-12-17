import UKLaw.Interpretation.PrimaryCommencement

open UKLaw.Interpretation.PrimaryCommencement

private def printedParagraphs : List (String × Nat) := [("f", 160), ("f", 202)]

example : (printedParagraphs.filter (fun row => row.1 == "f")).map Prod.snd = [160, 202] := by decide +kernel

example : readTiming .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) =
      .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readTiming .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) =
      .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ := by decide +kernel
