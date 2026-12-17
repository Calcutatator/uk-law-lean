import UKLaw.Legislation.NorthernIrelandJusticeCommencement

open UKLaw UKLaw.Legislation.NorthernIrelandJusticeCommencement Std.Time

private def beforeOrder : PlainDate := ⟨2016, 10, 30, by decide +kernel⟩
private def addresses : List String :=
  ["schedule/8/paragraph/1", "schedule/8/paragraph/2",
   "schedule/8/paragraph/2/a", "schedule/8/paragraph/2/b",
   "schedule/8/paragraph/3"]

example : addresses.map candidateDateUnderOrder = List.replicate 5 none ∧
    addresses.map (commencement beforeOrder) = List.replicate 5 (.wholeStarted transitionScheduleStart) ∧
    addresses.map (commencement courtReorganisationDay) =
      List.replicate 5 (.wholeStarted transitionScheduleStart) := by decide +kernel

example : commencement beforeOrder "section/4" = .wholeStartScheduled courtReorganisationDay ∧
    commencement courtReorganisationDay "section/5" = .wholeStarted courtReorganisationDay := by
  decide +kernel

example : layMagistrateCarriedOver beforeOrder .established .established .established = .ruledOut ∧
    layMagistrateCarriedOver courtReorganisationDay .established .established .unverified = .unverified ∧
    layMagistrateCarriedOver courtReorganisationDay .established .established .established = .established ∧
    justiceOfThePeaceCarriedOver beforeOrder .established = .ruledOut ∧
    justiceOfThePeaceCarriedOver courtReorganisationDay .established = .established := by decide +kernel
