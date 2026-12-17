import UKLaw.Interpretation.Scope

namespace UKLaw.Interpretation.PrimaryInventory

open Scope

inductive ChurchMaker where
  | generalSynod
  | churchAssembly
  | unverified
deriving DecidableEq, Repr

/-- Take a checked registration identifier and any reviewed evidence of the maker
    of a Church Measure. The route alone says nothing about whether an Act or any
    of its provisions actually commenced, was repealed or remains applicable. -/
def registeredRoute (id : String) (identityConfirmed : Bool) (assent : LegislativeMoment)
    (church : ChurchMaker) :
    Assessment CommencementRoute :=
  if !identityConfirmed then .needsEvidence .legislativeIdentity
  else if id == "asp/2010/10" then primaryRoute .interpretationAndLegislativeReformScotlandAct2010 assent
  else if id == "anaw/2019/4" then primaryRoute .legislationWalesAct2019 assent
  else if id.startsWith "ukpga/" || id.startsWith "ukla/" || id.startsWith "ukppa/" then
    primaryRoute .parliament assent
  else if id.startsWith "asp/" then primaryRoute .scottishParliament assent
  else if id.startsWith "anaw/" || id.startsWith "asc/" then primaryRoute .welshAct assent
  else if id.startsWith "mwa/" then primaryRoute .welshMeasure assent
  else if id.startsWith "apni/" || id.startsWith "nia/" then
    primaryRoute .northernIrelandParliamentOrAssembly assent
  else if id.startsWith "ukcm/" then
    match church with
    | .generalSynod => primaryRoute .generalSynodMeasure assent
    | .churchAssembly => primaryRoute .churchAssemblyMeasure assent
    | .unverified => .needsEvidence .legislativeMaker
  else .outsideRule

/-- Output format for the audit ledger. -/
def routeName : Assessment CommencementRoute → String
  | .established (.standard .parliamentAct) => "interpretation_act_1978_section_4"
  | .established (.standard .welshPrimaryUnder1978) => "interpretation_act_1978_section_23b"
  | .established (.standard .scottishParliamentAct) => "scottish_act_2010"
  | .established (.standard .welshAct) => "welsh_act_2019"
  | .established (.standard .northernIrelandAct) => "northern_ireland_act_1954"
  | .established .pre2010ScottishAct => "scottish_order_1999"
  | .established (.standard .ukSubordinateLegislation) => "interpretation_act_1978_section_23"
  | .established (.standard .scottishInstrument) => "scottish_instrument_2010"
  | .established (.standard .welshInstrument) => "welsh_instrument_2019"
  | .established (.standard .northernIrelandInstrument) => "northern_ireland_instrument_1954"
  | .established .pre2010ScottishInstrument => "scottish_instrument_order_1999"
  | .outsideRule => "outside_model"
  | .displaced => "displaced"
  | .needsEvidence .enactmentDate => "requires_assent_date"
  | .needsEvidence .legislativeIdentity => "requires_identity"
  | .needsEvidence .legislativeMaker => "requires_maker"
  | .needsEvidence _ => "requires_other_evidence"

end UKLaw.Interpretation.PrimaryInventory
