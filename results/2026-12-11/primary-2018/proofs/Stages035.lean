import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/427"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/428"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/429"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/432"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/433"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/434"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/435"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/437"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/438"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/439"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/441"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/442"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/445"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/448"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/449"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/451"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/452"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/454"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/456"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/457"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/461"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/463"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/465"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/466"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/467"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/468"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/469"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/470"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/471"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/472"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/480"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/482"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/484"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/485"), (some "557/140/29/545/135/494"), (some ⟨2019, 9, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/487"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/488"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/489"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/490"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/491"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/493"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/2"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/4"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/5"), (some "557/140/29/545/135/500"), (some ⟨2019, 9, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/7"), (some "557/140/29/545/135/503"), (some ⟨2019, 9, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/9"), (some "557/140/29/545/135/506"), (some ⟨2019, 9, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/11"), (some "557/140/29/545/135/509"), (some ⟨2019, 9, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/12"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/13"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/16"), (some "557/140/29/545/135/512"), (some ⟨2019, 9, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/17"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/19"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/20"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/21"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/22"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/23"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/24"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/25"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/26"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/27"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/30"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/33"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/34"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/36"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/38"), (some "557/139/430/545/252/494"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/430/545/252/494", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/38"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/42"), (some "557/139/430/545/252/500"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .qualified⟩, [⟨"557/139/430/545/252/500", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/42"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/43"), (some "557/139/430/545/252/503"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .qualified⟩, [⟨"557/139/430/545/252/503", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/43"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/44"), (some "557/139/430/545/252/506"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .qualified⟩, [⟨"557/139/430/545/252/506", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/44"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/45"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/46"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/48"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/49"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/50"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/51"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/54"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/56"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/57"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/59"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/62"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/63"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/65"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/66"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/67"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/68"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/70"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/71"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/72"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/73"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/74"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/75"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/77"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/78"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/79"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/80"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/82"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/84"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/85"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
