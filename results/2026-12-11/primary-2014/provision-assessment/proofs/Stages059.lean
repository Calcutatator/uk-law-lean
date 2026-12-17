import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/137"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/304/287"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/305"), (some "443/156/239/392/152/406"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/257"), (some "443/156/239/392/257/404/408"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/287"), (some "443/156/239/392/257/404/408"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/308"), (some "443/156/239/392/257/404/408"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/179"), (some "443/156/239/392/257/404/409"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/217/389"), (some "443/156/239/392/257/404/410"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/232"), (some "443/156/239/392/257/404/411"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/240"), (some "443/156/239/392/257/404/411"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/258"), (some "443/156/239/392/257/404/444"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/265"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/266"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/271"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/272"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/275"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/279"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/283"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/285"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/288"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/291"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/294"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/296"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/298"), (some "443/156/239/392/257/404/445"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/297"), (some "443/156/239/392/257/404/446"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/309"), (some "443/156/239/392/257/404/447"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/376"), (some "443/156/225/392/257/396/408"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/0"), (some "443/156/225/392/257/396/409"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/152"), (some "443/156/225/392/257/396/410"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/335"), (some "443/156/225/392/257/396/410"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/352"), (some "443/156/225/392/257/396/410"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/381/369"), (some "443/156/225/392/257/396/410"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/358"), (some "443/156/183/392/152/402/408"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/183/392/152/402/408", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/435/18/428/358"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/363"), (some "443/156/183/392/152/402/409"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/183/392/152/402/409", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/435/18/428/363"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/367"), (some "443/156/183/392/152/402/410"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/183/392/152/402/410", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/435/18/428/367"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/372"), (some "443/156/183/392/152/402/411"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/183/392/152/402/411", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/435/18/428/372"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/374"), (some "443/156/183/392/152/402/444"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .remainder⟩, [⟨"443/156/183/392/152/402/444", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/435/18/428/374"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/8"), (some "443/156/183/392/152/402/445"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/8"), (some "443/156/183/392/257/396"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"443/156/183/392/257/396", ⟨2014, 9, 1, by decide +kernel⟩, ⟨["442/156/32/435/18/428/8"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/8"), (some "443/156/183/392/287/398"), (some ⟨2014, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/9"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/10"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/11"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/15"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/17"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/19"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/26"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/27"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/28"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/29"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/31"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/33"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/34"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/38"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/40"), (some "443/156/140/392/152/438"), (some ⟨2014, 7, 21, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/140/392/152/438", ⟨2014, 7, 21, by decide +kernel⟩, ⟨["442/156/32/435/18/428/9", "442/156/32/435/18/428/10", "442/156/32/435/18/428/11", "442/156/32/435/18/428/15", "442/156/32/435/18/428/17", "442/156/32/435/18/428/19", "442/156/32/435/18/428/26", "442/156/32/435/18/428/27", "442/156/32/435/18/428/28", "442/156/32/435/18/428/29", "442/156/32/435/18/428/31", "442/156/32/435/18/428/33", "442/156/32/435/18/428/34", "442/156/32/435/18/428/38", "442/156/32/435/18/428/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/435/18/428/32"), (some "449/156/41/392/152/398/408"), (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/153"), (some "449/156/41/392/152/398/409"), (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/32"), (some "443/156/380/392/152/398/408"), (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/153"), (some "443/156/380/392/152/398/409"), (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 2)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/359"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/361"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/362"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/365"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/374"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/383"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/387"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/2"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/8"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/43"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/44"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/435/18/428/384"), (some "443/156/327/392/257/396"), (some ⟨2014, 3, 20, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/327/392/257/396", ⟨2014, 3, 20, by decide +kernel⟩, ⟨["442/156/32/435/18/428/384", "442/156/32/435/18/428/385"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/435/18/428/385"), (some "443/156/327/392/257/396"), (some ⟨2014, 3, 20, by decide +kernel⟩), none, .whole⟩, [⟨"443/156/327/392/257/396", ⟨2014, 3, 20, by decide +kernel⟩, ⟨["442/156/32/435/18/428/384", "442/156/32/435/18/428/385"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/52/436/257"), (some "442/156/52/436/250/322"), (some ⟨2016, 3, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/52/436/287"), (some "442/156/52/436/250/322"), (some ⟨2016, 3, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/52/436/308"), (some "442/156/52/436/250/322"), (some ⟨2016, 3, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/52/436/352"), (some "443/156/243/392/152/0/389"), (some ⟨2014, 9, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/243/392/152/0/389", ⟨2014, 9, 27, by decide +kernel⟩, ⟨["442/156/52/436/352"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 27, by decide +kernel⟩], 1),
  (⟨(some "442/156/52/436/369"), (some "443/156/243/392/152/0/394"), (some ⟨2014, 9, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/243/392/152/0/394", ⟨2014, 9, 27, by decide +kernel⟩, ⟨["442/156/52/436/369"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 9, 27, by decide +kernel⟩], 1),
  (⟨(some "442/156/52/436/64"), (some "443/156/243/392/152/152/389"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/243/392/152/152/389", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/52/436/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/52/436/78"), (some "443/156/243/392/152/152/394"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/243/392/152/152/394", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/52/436/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/52/436/90"), (some "443/156/243/392/152/152/396"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"443/156/243/392/152/152/396", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/52/436/90"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/90/436/0"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/152"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/257"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/90/436/287"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/308"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/322"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/335"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/352"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/369"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/1"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/436/18"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/435/0"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/435/152/428/0"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/435/152/428/152"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/90/435/152/428/257"), (some "443/156/168/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
