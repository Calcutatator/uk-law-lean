import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/204/436/137"), (some "443/157/388/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/153"), (some "443/157/388/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/204/436/179"), (some "443/157/388/392/152/398"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/436/122/152"), (some "443/157/377/392/152"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/436/122/257"), (some "443/157/377/392/152"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/436/122/287"), (some "443/157/377/392/152"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/436/265/152"), (some "443/156/253/392/152"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/436/265/257"), (some "443/156/253/392/152"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/436/259"), (some "443/159/30/392/152"), (some ⟨2017, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/159/30/392/152", ⟨2017, 12, 1, by decide +kernel⟩, ⟨["442/156/240/436/259"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/287/428/0"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/152"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/287"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/240/435/287/428/308"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/322"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/335"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/352"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/369"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/1"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/18"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/32"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/52"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/287/428/64"), (some "443/156/196/392/152"), (some ⟨2014, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/240/435/179/428/0"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/179/428/152"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/240/435/179/428/287"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/179/428/308"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/179/428/322"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/179/428/335"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/179/428/352"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/179/428/369"), (some "443/157/355/392/152"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/355/392/152", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/240/435/179/428/0", "442/156/240/435/179/428/152", "442/156/240/435/179/428/287", "442/156/240/435/179/428/308", "442/156/240/435/179/428/322", "442/156/240/435/179/428/335", "442/156/240/435/179/428/352", "442/156/240/435/179/428/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/240/435/279/428/192/0"), (some "443/156/227/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/245/436/0/322"), (some "443/157/375/392/152"), (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/157/375/392/152", ⟨2015, 4, 13, by decide +kernel⟩, ⟨["442/156/245/436/0/322"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 13, by decide +kernel⟩], 1),
  (⟨(some "442/156/250/436/0"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/0"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/257"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/257"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/287"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/287"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/322"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/322"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/335"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/335"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/352"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/352"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/369"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/369"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/1"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/1"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/18"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/18"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/32"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/32"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/52"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/52"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/64"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/64"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/78"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/78"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/105"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/105"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/122"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/122"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/137"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/137"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/153"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/153"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/179"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/179"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/192"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/192"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/204"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/204"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/217"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/217"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/232"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/232"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/325"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/325"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/152"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/257"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/287"), none, (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/152"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/257"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/340/287"), none, (some ⟨2018, 2, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/250/436/0"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/257"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/287"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/322"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/335"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/352"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/369"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/1"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/18"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/32"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/52"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/250/436/64"), (some "443/159/21/433/152"), (some ⟨2017, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
