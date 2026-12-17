import UKLaw.Legislation.RemoteGambling2014

open Std.Time UKLaw UKLaw.Legislation.RemoteGambling2014
open UKLaw.Interpretation.AppointedCommencement (Territory)

example : royalAssent = ⟨2014, 5, 14, by decide +kernel⟩ ∧
    firstPrintedAppointment = ⟨2014, 10, 1, by decide +kernel⟩ ∧
    appointmentAmended = ⟨2014, 9, 29, by decide +kernel⟩ ∧
    revisedAppointment = ⟨2014, 11, 1, by decide +kernel⟩ ∧
    levyAppointment = ⟨2017, 1, 31, by decide +kernel⟩ := by decide +kernel

def sourceExtent : List (Provision × List Territory) := [
  (.licensingAmendments, [.england, .wales, .scotland]),
  (.advanceApplications, [.england, .wales, .scotland]),
  (.levyRegulationPower, [.england, .wales, .scotland]),
  (.repealForeignAdvertising, [.england, .wales, .scotland, .northernIreland]),
  (.consequentialAdvertisingEdits, [.england, .wales, .scotland]),
  (.greatBritainRemoteAdvertising, [.england, .wales, .scotland]),
  (.northernIrelandAdvertising, [.northernIreland]),
  (.finalProvisions, [.england, .wales, .scotland, .northernIreland])
]

example : sourceExtent.all (fun (p, listed) =>
    ([.england, .wales, .scotland, .northernIreland] : List Territory).all (fun t => extent p t == listed.contains t)) =
    true := by decide +kernel

private def ordinary : FinancialInstrumentEvidence := ⟨.ruledOut, .ruledOut⟩
private def financial : FinancialInstrumentEvidence := ⟨.ruledOut, .established⟩
private def unlicensed : AdvertisingFacts :=
  ⟨.established, .established, .ruledOut, .ruledOut, .remote ⟨.ruledOut, .ruledOut, .ruledOut, .established⟩⟩

example : appointedDay .advanceApplications .england ordinary = .established royalAssent ∧
    appointedDay .levyRegulationPower .wales ordinary = .established levyAppointment ∧
    appointedDay .licensingAmendments .scotland ordinary = .established revisedAppointment ∧
    appointedDay .licensingAmendments .scotland financial = .needsEvidence .appointment ∧
    appointedDay .northernIrelandAdvertising .scotland ordinary = .outsideRule ∧
    appointedDay .northernIrelandAdvertising .northernIreland ordinary = .established revisedAppointment := by decide +kernel

example : northernIrelandOffence firstPrintedAppointment unlicensed = .ruledOut ∧
    northernIrelandOffence revisedAppointment unlicensed = .established ∧
    northernIrelandOffence revisedAppointment
      { unlicensed with facilitiesProvidedInRelianceOnPart5Licence := .unverified } = .unverified ∧
    northernIrelandOffence revisedAppointment { unlicensed with channel := .otherThanRemote .ruledOut } = .ruledOut ∧
    section5SummaryPenalty = ⟨6, 5, true⟩ := by decide +kernel

example : remoteFacilitiesTerritorialGate .ruledOut .established .ruledOut = .ruledOut ∧
    remoteFacilitiesTerritorialGate .ruledOut .established .established = .established ∧
    remoteFacilitiesTerritorialGate .established .ruledOut .ruledOut = .established ∧
    remoteAdvertisingConnection .ruledOut .established = .established := by decide +kernel
