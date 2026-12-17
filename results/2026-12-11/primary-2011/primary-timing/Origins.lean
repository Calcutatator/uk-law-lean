import UKLaw.Interpretation.PrimaryInventory
import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Legislation.CollectiveInvestments2011
import UKLaw.Legislation.TimingConditions2011

open UKLaw.Interpretation.PrimaryInventory UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Legislation.CollectiveInvestments2011

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem routesAndDateDependencies0 :
    registeredRoute "asp/2011/1" true (.day ⟨2011, 1, 6, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/2" true (.day ⟨2011, 1, 20, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/3" true (.day ⟨2011, 2, 23, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/4" true (.day ⟨2011, 3, 16, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/5" true (.day ⟨2011, 3, 31, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/6" true (.day ⟨2011, 4, 7, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/7" true (.day ⟨2011, 4, 7, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/8" true (.day ⟨2011, 4, 7, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/9" true (.day ⟨2011, 4, 12, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/10" true (.day ⟨2011, 4, 20, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) := by
  decide +kernel

theorem routesAndDateDependencies10 :
    registeredRoute "asp/2011/11" true (.day ⟨2011, 4, 20, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/12" true (.day ⟨2011, 4, 20, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/13" true (.day ⟨2011, 4, 20, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/14" true (.day ⟨2011, 4, 20, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/15" true (.day ⟨2011, 4, 27, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2011/16" true (.day ⟨2011, 4, 27, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "mwa/2011/1" true (.day ⟨2011, 2, 9, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2011/2" true (.day ⟨2011, 3, 16, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2011/3" true (.day ⟨2011, 4, 7, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2011/4" true (.day ⟨2011, 5, 10, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) := by
  decide +kernel

theorem routesAndDateDependencies20 :
    registeredRoute "mwa/2011/5" true (.day ⟨2011, 5, 10, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2011/6" true (.day ⟨2011, 5, 10, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2011/7" true (.day ⟨2011, 5, 10, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "nia/2011/1" true (.day ⟨2011, 1, 25, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/2" true (.day ⟨2011, 1, 25, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/3" true (.day ⟨2011, 1, 25, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/4" true (.day ⟨2011, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/5" true (.day ⟨2011, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/6" true (.day ⟨2011, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/7" true (.day ⟨2011, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) := by
  decide +kernel

theorem routesAndDateDependencies30 :
    registeredRoute "nia/2011/8" true (.day ⟨2011, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/9" true (.day ⟨2011, 3, 8, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/10" true (.day ⟨2011, 3, 16, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/11" true (.day ⟨2011, 3, 16, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/12" true (.day ⟨2011, 3, 16, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/13" true (.day ⟨2011, 3, 22, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/14" true (.day ⟨2011, 3, 22, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/15" true (.day ⟨2011, 3, 29, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/16" true (.day ⟨2011, 3, 29, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/17" true (.day ⟨2011, 3, 29, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) := by
  decide +kernel

theorem routesAndDateDependencies40 :
    registeredRoute "nia/2011/18" true (.day ⟨2011, 3, 29, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/19" true (.day ⟨2011, 5, 3, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/20" true (.day ⟨2011, 5, 3, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/21" true (.day ⟨2011, 5, 3, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/22" true (.day ⟨2011, 5, 3, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/23" true (.day ⟨2011, 5, 4, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/24" true (.day ⟨2011, 5, 4, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/25" true (.day ⟨2011, 5, 4, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/26" true (.day ⟨2011, 5, 4, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/27" true (.day ⟨2011, 5, 9, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) := by
  decide +kernel

theorem routesAndDateDependencies50 :
    registeredRoute "nia/2011/28" true (.day ⟨2011, 7, 25, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2011/29" true (.day ⟨2011, 7, 25, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "ukcm/2011/1" true (.day ⟨2011, 5, 24, by decide +kernel⟩) .generalSynod = .established (.standard .parliamentAct) ∧
    registeredRoute "ukcm/2011/2" true (.day ⟨2011, 5, 24, by decide +kernel⟩) .generalSynod = .established (.standard .parliamentAct) ∧
    registeredRoute "ukcm/2011/3" true (.day ⟨2011, 5, 24, by decide +kernel⟩) .generalSynod = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/1" true (.day ⟨2011, 2, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/2" true (.day ⟨2011, 3, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/3" true (.day ⟨2011, 3, 22, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/4" true (.day ⟨2011, 3, 22, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/5" true (.day ⟨2011, 6, 13, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routesAndDateDependencies60 :
    registeredRoute "ukpga/2011/6" true (.day ⟨2011, 7, 12, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/7" true (.day ⟨2011, 7, 12, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/8" true (.day ⟨2011, 7, 12, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/9" true (.day ⟨2011, 7, 12, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/10" true (.day ⟨2011, 7, 19, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/11" true (.day ⟨2011, 7, 19, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/12" true (.day ⟨2011, 7, 19, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/13" true (.day ⟨2011, 9, 15, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/14" true (.day ⟨2011, 9, 15, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/15" true (.day ⟨2011, 10, 18, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routesAndDateDependencies70 :
    registeredRoute "ukpga/2011/16" true (.day ⟨2011, 10, 18, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/17" true (.day ⟨2011, 11, 3, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/18" true (.day ⟨2011, 11, 3, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/19" true (.day ⟨2011, 11, 3, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/20" true (.day ⟨2011, 11, 15, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/21" true (.day ⟨2011, 11, 15, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/22" true (.day ⟨2011, 12, 14, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/23" true (.day ⟨2011, 12, 14, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/24" true (.day ⟨2011, 12, 14, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2011/25" true (.day ⟨2011, 12, 14, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routesAndDateDependencies80 :
    readClause .northernIrelandAct ⟨2011, 4, 11, by decide +kernel⟩ .commencement (.monthsFromAssent 36) .unconditional = .dated .commencement ⟨2014, 4, 11, by decide +kernel⟩ ∧
    firstSundayAfter ⟨2011, 7, 19, by decide +kernel⟩ = some ⟨2011, 7, 24, by decide +kernel⟩ := by
  decide +kernel
