import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/86"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/87"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/88"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/90"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/91"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/92"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/94"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/95"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/97"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/98"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/99"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/100"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/101"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/103"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/104"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/105"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/106"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/107"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/108"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/109"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/114"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/115"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/117"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/118"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/119"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/120"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/121"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/122"), (some "557/139/430/545/252/509"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .remainder⟩, [⟨"557/139/430/545/252/509", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/122"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/123"), (some "557/139/430/545/252/512"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/430/545/252/512", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/125"), (some "557/139/430/545/252/515"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .remainder⟩, [⟨"557/139/430/545/252/515", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/125"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/126"), (some "557/139/430/545/252/518"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .remainder⟩, [⟨"557/139/430/545/252/518", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/126"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/127"), (some "557/139/430/545/252/520"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/430/545/252/520", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/127"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/128"), (some "557/139/430/545/252/525"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/430/545/252/525", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/128"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/129"), (some "557/139/430/545/252/527"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/430/545/252/527", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/130"), (some "557/139/430/545/252/529"), (some ⟨2018, 7, 23, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/430/545/252/529", ⟨2018, 7, 23, by decide +kernel⟩, ⟨["556/139/32/549/130"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/32/549/131"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/549/132"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/133"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/134"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/137"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/138"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/141"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/146"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/150"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/151"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/155"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/157/0"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/549/157/252"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/0/539/0"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/135"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/252"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/364"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/412"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/426"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/440"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/460"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/479"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/1"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/18"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/32"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/0/539/47"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/64"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/76"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/89"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/102"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/113"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/124"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/136"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/153"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/164"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/175"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/186"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/0/539/197"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/208"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/219"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/230"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/241"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/253"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/264"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/275"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/286"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/297"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/308"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/319"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/0/539/331"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/342"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/353"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/365"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/0/539/376"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/0"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/135"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/252"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/364"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/412"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/426"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/135/539/440"), (some "557/139/430/545/135/0/500"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
