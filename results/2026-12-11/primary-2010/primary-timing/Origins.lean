import UKLaw.Interpretation.PrimaryInventory
open UKLaw.Interpretation.PrimaryInventory

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem routes0 :
    registeredRoute "asp/2010/1" true (.day ⟨2010, 1, 5, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/10" true (.day ⟨2010, 6, 3, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/11" true (.day ⟨2010, 7, 19, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/12" true (.day ⟨2010, 7, 27, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/13" true (.day ⟨2010, 8, 6, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/14" true (.day ⟨2010, 8, 6, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/15" true (.day ⟨2010, 10, 29, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/16" true (.day ⟨2010, 11, 9, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/17" true (.day ⟨2010, 12, 9, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) ∧
    registeredRoute "asp/2010/18" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (.standard .scottishParliamentAct) := by
  decide +kernel

theorem routes10 :
    registeredRoute "asp/2010/2" true (.day ⟨2010, 1, 5, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/3" true (.day ⟨2010, 3, 3, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/4" true (.day ⟨2010, 3, 10, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/5" true (.day ⟨2010, 3, 10, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/6" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/7" true (.day ⟨2010, 4, 9, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/8" true (.day ⟨2010, 4, 28, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "asp/2010/9" true (.day ⟨2010, 5, 26, by decide +kernel⟩) .unverified = .established .pre2010ScottishAct ∧
    registeredRoute "mwa/2010/1" true (.day ⟨2010, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2010/2" true (.day ⟨2010, 3, 17, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) := by
  decide +kernel

theorem routes20 :
    registeredRoute "mwa/2010/3" true (.day ⟨2010, 5, 11, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2010/4" true (.day ⟨2010, 7, 21, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2010/5" true (.day ⟨2010, 11, 10, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2010/6" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2010/7" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "mwa/2010/8" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (.standard .welshPrimaryUnder1978) ∧
    registeredRoute "nia/2010/1" true (.day ⟨2010, 1, 22, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/10" true (.day ⟨2010, 6, 28, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/11" true (.day ⟨2010, 6, 28, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/12" true (.day ⟨2010, 8, 2, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) := by
  decide +kernel

theorem routes30 :
    registeredRoute "nia/2010/13" true (.day ⟨2010, 8, 13, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/14" true (.day ⟨2010, 8, 13, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/15" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/16" true (.day ⟨2010, 12, 15, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/2" true (.day ⟨2010, 1, 22, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/3" true (.day ⟨2010, 2, 12, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/4" true (.day ⟨2010, 2, 12, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/5" true (.day ⟨2010, 3, 12, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/6" true (.day ⟨2010, 3, 12, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/7" true (.day ⟨2010, 3, 26, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) := by
  decide +kernel

theorem routes40 :
    registeredRoute "nia/2010/8" true (.day ⟨2010, 3, 26, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "nia/2010/9" true (.day ⟨2010, 4, 13, by decide +kernel⟩) .unverified = .established (.standard .northernIrelandAct) ∧
    registeredRoute "ukcm/2010/1" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .generalSynod = .established (.standard .parliamentAct) ∧
    registeredRoute "ukcm/2010/2" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .generalSynod = .established (.standard .parliamentAct) ∧
    registeredRoute "ukcm/2010/3" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .generalSynod = .established (.standard .parliamentAct) ∧
    registeredRoute "ukla/2010/1" true (.day ⟨2010, 1, 21, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukla/2010/2" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukla/2010/3" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukla/2010/4" true (.day ⟨2010, 7, 27, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukla/2010/5" true (.day ⟨2010, 7, 27, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routes50 :
    registeredRoute "ukpga/2010/1" true (.day ⟨2010, 1, 21, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/10" true (.day ⟨2010, 3, 25, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/11" true (.day ⟨2010, 3, 25, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/12" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/13" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/14" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/15" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/16" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/17" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/18" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routes60 :
    registeredRoute "ukpga/2010/19" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/2" true (.day ⟨2010, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/20" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/21" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/22" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/23" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/24" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/25" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/26" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/27" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routes70 :
    registeredRoute "ukpga/2010/28" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/29" true (.day ⟨2010, 4, 8, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/3" true (.day ⟨2010, 2, 10, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/30" true (.day ⟨2010, 7, 29, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/31" true (.day ⟨2010, 7, 27, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/32" true (.day ⟨2010, 7, 27, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/33" true (.day ⟨2010, 12, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/34" true (.day ⟨2010, 12, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/35" true (.day ⟨2010, 12, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/36" true (.day ⟨2010, 12, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routes80 :
    registeredRoute "ukpga/2010/37" true (.day ⟨2010, 12, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/38" true (.day ⟨2010, 12, 16, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/39" true (.day ⟨2010, 12, 21, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/4" true (.day ⟨2010, 3, 3, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/40" true (.day ⟨2010, 12, 21, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/41" true (.day ⟨2010, 12, 21, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/5" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/6" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/7" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) ∧
    registeredRoute "ukpga/2010/8" true (.day ⟨2010, 3, 18, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel

theorem routes90 :
    registeredRoute "ukpga/2010/9" true (.day ⟨2010, 3, 25, by decide +kernel⟩) .unverified = .established (.standard .parliamentAct) := by
  decide +kernel
