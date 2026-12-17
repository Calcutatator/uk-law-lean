import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/254"), (some "443/158/344/433/152/0"), (some ⟨2016, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/158/344/433/152/0", ⟨2016, 7, 20, by decide +kernel⟩, ⟨["442/156/250/436/240", "442/156/250/436/245", "442/156/250/436/250", "442/156/250/436/254", "442/156/250/436/296"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "442/156/250/436/296"), (some "443/158/344/433/152/0"), (some ⟨2016, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/158/344/433/152/0", ⟨2016, 7, 20, by decide +kernel⟩, ⟨["442/156/250/436/240", "442/156/250/436/245", "442/156/250/436/250", "442/156/250/436/254", "442/156/250/436/296"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 20, by decide +kernel⟩], 1),
  (⟨(some "442/156/250/436/304"), (some "443/158/344/433/152/152"), (some ⟨2016, 7, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/158/344/433/152/152", ⟨2016, 7, 20, by decide +kernel⟩, ⟨["442/156/250/436/304"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/254/436/352"), (some "443/160/368/392/257"), (some ⟨2018, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/254/436/369"), (some "443/160/368/392/257"), (some ⟨2018, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/160/368/392/287"), (some ⟨2018, 7, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/254/436/153"), (some "443/158/45/392/152"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/158/45/392/152", ⟨2017, 1, 1, by decide +kernel⟩, ⟨["442/156/254/436/153"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 1, 1, by decide +kernel⟩], 1)
]

example : cases.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 7 := by decide +kernel
