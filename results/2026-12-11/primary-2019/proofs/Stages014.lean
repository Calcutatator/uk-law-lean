import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/78/198/130"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/143"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/155"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/168"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/1"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/7"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/18"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/27"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/32"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/36"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/38"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/39"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/78/198/42"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/44"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/47"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/57"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/58"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/60"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/62"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/64"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/67"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/69"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/72"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/76"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/78/198/79"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/82"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/84"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/86"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/88"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/90"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/91"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/92"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/95"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/98"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/100"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/101"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/78/198/106"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/109"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/110"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/112"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/113"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/114"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/115"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/117"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/119"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/120"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/121"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/123"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/78/198/124"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/125"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/126"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/127"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/128"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/129"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/131"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/132"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/133"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/135"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/136"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/39"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/99/198/42"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/46"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/78"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/99"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/118"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/130"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/143"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/155"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/47/0"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/57"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/58"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/60"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/99/198/62"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/64"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/67"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/72"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/76"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/79"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/82"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/84"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/99/198/86"), (some "211/49/154/202/46/185"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/99/205/0"), (some "211/48/163/202/78/172"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/172", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/46"), (some "211/48/163/202/78/177"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/177", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/78/0"), (some "211/48/163/202/78/179"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/99/205/99"), (some "211/48/163/202/78/180"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/180", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/118"), (some "211/48/163/202/78/181"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/181", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/130"), (some "211/48/163/202/78/182"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/48/163/202/78/182", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/143"), (some "211/48/163/202/78/183"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"211/48/163/202/78/183", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/155"), (some "211/48/163/202/78/184"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/184", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/1"), (some "211/48/163/202/78/185"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/185", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/7"), (some "211/48/163/202/78/190"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/190", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/7"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/18"), (some "211/48/163/202/78/191"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/191", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/18"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/27"), (some "211/48/163/202/78/192"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/192", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/27"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/32"), (some "211/48/163/202/78/193"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/193", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/36"), (some "211/48/163/202/78/194"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/194", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/36"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "210/48/99/205/38"), (some "211/48/163/202/78/196"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"211/48/163/202/78/196", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["210/48/99/205/38"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
