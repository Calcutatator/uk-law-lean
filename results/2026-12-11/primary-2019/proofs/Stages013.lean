import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/204/118/198/46"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/78"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/99"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/118"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/130"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/143"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/155"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/168"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/1"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/7"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/18"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/27"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/204/118/198/32"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/36"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/38"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/39"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/42"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/44"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/47"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/57"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/58"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/60"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/62"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/64"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/204/118/198/67"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/69"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/72"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/76"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/79"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/82"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/84"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/86"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/88"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/90"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/91"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/92"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/204/118/198/95"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/98"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/100"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/101"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/106"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/109"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/110"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/112"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/113"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/114"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/115"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/117"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/204/118/198/119"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/0"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/46"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/78"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/99"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/118"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/130"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/143"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/155"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/168"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/1"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/7"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/204/42/198/18"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/27"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/32"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/42/198/36"), (some "211/48/30/202/46"), (some ⟨2019, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/127/46"), (some "211/48/170/202/46"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/127/99"), (some "211/48/170/202/46"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/205/58"), (some "211/50/134/202/46/172"), (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/134/202/46/172", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["210/48/78/205/58"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/78/204/78/198/110"), (some "211/50/134/202/46/177"), (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/134/202/46/177", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["210/48/78/204/78/198/110", "210/48/78/204/78/198/112"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/78/204/78/198/112"), (some "211/50/134/202/46/177"), (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"211/50/134/202/46/177", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["210/48/78/204/78/198/110", "210/48/78/204/78/198/112"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "210/48/78/205/38"), (some "211/49/154/202/46/172"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/205/39"), (some "211/49/154/202/46/177"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/205/42"), (some "211/49/154/202/46/179"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/205/44"), (some "211/49/154/202/46/180"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/205/58"), (some "211/49/154/202/46/182"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/205/60/0"), (some "211/49/154/202/46/184"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/0"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/46"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/78"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/99"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/130"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/143"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/155"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/168"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/1"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/78/204/46/198/7"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/18"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/27"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/32"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/36"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/38"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/46/198/39"), (some "211/49/154/202/46/181"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/0"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/46"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/78"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/99"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/78/204/78/198/118"), (some "211/49/154/202/46/183"), (some ⟨2020, 8, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
