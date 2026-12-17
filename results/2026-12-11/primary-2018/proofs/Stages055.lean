import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/32"), (some "557/144/239/545/252/494"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/47"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/47"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/64"), (some "557/144/239/545/364/494"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/494", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/64"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/76"), (some "557/144/239/545/364/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/500", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/76"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/89"), (some "557/144/239/545/364/503"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/503", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/89"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/102"), (some "557/144/239/545/364/506"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/506", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/102"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/113"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/124"), (some "557/144/239/545/364/512"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/512", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/124"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/136"), (some "557/144/239/545/364/515"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/515", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/136"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/153"), (some "557/144/239/545/364/518"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/518", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/153"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/164"), (some "557/144/239/545/364/520"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/520", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/175"), (some "557/144/239/545/364/525"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/525", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/175"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/186"), (some "557/144/239/545/364/527"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/527", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/197"), (some "557/144/239/545/364/529"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/529", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/208"), (some "557/144/239/545/364/531"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/531", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/208"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/219"), (some "557/144/239/545/364/533"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/533", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/219"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/230"), (some "557/144/239/545/364/536"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/536", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/230"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/241"), (some "557/144/239/545/364/538"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/538", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/253"), (some "557/144/239/545/364/542"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/542", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/253"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/264"), (some "557/144/239/545/364/544"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/544", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/264"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/275"), (some "557/144/239/545/364/547"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/547", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/275"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/286"), (some "557/144/239/545/364/552"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/552", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/286"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/297"), (some "557/144/239/545/364/554"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/554", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/297"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/308"), (some "557/144/239/545/364/559"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/559", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/308"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/319"), (some "557/144/239/545/364/564"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/564", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/319"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/0/539/0"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/0"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/135"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/135"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/252"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/252"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/412"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/412"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/426"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/426"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/548/0/539/440"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/440"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/460"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/460"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/1"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/1"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/64"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/64"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/76"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/76"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/89"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/89"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/548/0/539/102"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/102"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/113"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/113"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/153"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/153"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/164"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/164"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/197"), (some "557/144/239/545/252/500"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/197"), (some "557/144/239/545/252/500"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/548/0/539/364"), (some "557/144/239/545/364/567"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/567", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/548/0/539/364", "556/139/253/548/0/539/479", "556/139/253/548/0/539/124", "556/139/253/548/0/539/136", "556/139/253/548/0/539/175", "556/139/253/548/0/539/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/0/539/479"), (some "557/144/239/545/364/567"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/567", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/548/0/539/364", "556/139/253/548/0/539/479", "556/139/253/548/0/539/124", "556/139/253/548/0/539/136", "556/139/253/548/0/539/175", "556/139/253/548/0/539/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/548/0/539/124"), (some "557/144/239/545/364/567"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/567", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/548/0/539/364", "556/139/253/548/0/539/479", "556/139/253/548/0/539/124", "556/139/253/548/0/539/136", "556/139/253/548/0/539/175", "556/139/253/548/0/539/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/0/539/136"), (some "557/144/239/545/364/567"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/567", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/548/0/539/364", "556/139/253/548/0/539/479", "556/139/253/548/0/539/124", "556/139/253/548/0/539/136", "556/139/253/548/0/539/175", "556/139/253/548/0/539/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/0/539/175"), (some "557/144/239/545/364/567"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/567", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/548/0/539/364", "556/139/253/548/0/539/479", "556/139/253/548/0/539/124", "556/139/253/548/0/539/136", "556/139/253/548/0/539/175", "556/139/253/548/0/539/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/0/539/186"), (some "557/144/239/545/364/567"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/567", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/548/0/539/364", "556/139/253/548/0/539/479", "556/139/253/548/0/539/124", "556/139/253/548/0/539/136", "556/139/253/548/0/539/175", "556/139/253/548/0/539/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/0"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/135"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/252"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/364"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/412"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/426"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/440"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/460"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/548/135/539/479"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/1"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/18"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/32"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/47"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/548/135/539/64"), (some "557/144/239/545/364/509"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"557/144/239/545/364/509", ⟨2022, 6, 6, by decide +kernel⟩, ⟨["556/139/253/549/113", "556/139/253/548/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/253/549/0"), (some "557/144/485/545/135"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/135"), (some "557/144/485/545/252/494"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/135"), (some "557/144/485/545/252/494"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/252"), (some "557/144/485/545/252/500"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/252"), (some "557/144/485/545/252/500"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/364"), (some "557/144/485/545/252/503"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/253/549/364"), (some "557/144/485/545/252/503"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/412"), (some "557/144/485/545/252/506"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/412"), (some "557/144/485/545/252/506"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/426"), (some "557/144/485/545/252/509"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/426"), (some "557/144/485/545/252/509"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/440"), (some "557/144/485/545/252/512"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/440"), (some "557/144/485/545/252/512"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/460"), (some "557/144/485/545/252/515"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/460"), (some "557/144/485/545/252/515"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/479"), (some "557/144/485/545/252/518"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/479"), (some "557/144/485/545/252/518"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/1"), (some "557/144/485/545/252/520"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
