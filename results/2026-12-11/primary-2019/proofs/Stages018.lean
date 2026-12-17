import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/82/205/69"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/72"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/76"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/79"), (some "195/49/59/175/46/172"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/0"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/46"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/78"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/99"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/118"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/130"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/143"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/155"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/82/204/46/198/168"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/1"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/7"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/18"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/27"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/32"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/46/198/36"), (some "195/49/59/175/46/177"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/0"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/46"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/78"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/99"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/118"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/82/205/130"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/143"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/155"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/168"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/1"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/7"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/18"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/27"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/32"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/36"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/38"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/39"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/82/205/42"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/44"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/205/47"), (some "195/49/115/175/46/172"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/0"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/46"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/78"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/99"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/118"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/130"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/143"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/155"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/168"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/82/204/0/198/1"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/7"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/18"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/27"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/82/204/0/198/32"), (some "195/49/115/175/46/177"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 5 := by decide +kernel
