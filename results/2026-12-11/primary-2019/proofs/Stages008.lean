import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/168/205/47/0"), (some "206/48/81/202/78/0"), (some ⟨2020, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/205/47/46"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/205/57"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/0"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/46"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/78"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/99"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/118"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/130"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/143"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/155"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/0/198/168"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/168/204/0/198/1"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/0"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/46"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/78"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/99"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/118"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/130"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/143"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/155"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/168"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/1"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/204/46/198/7"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/168/205/0"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/205/46"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/205/78"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/168/205/99"), (some "206/48/81/202/46"), (some ⟨2019, 10, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/143/46/183"), (some "206/50/87/202/46"), (some ⟨2021, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/50/87/202/46", ⟨2021, 10, 11, by decide +kernel⟩, ⟨["176/48/1/205/143/46/183"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 11, by decide +kernel⟩], 1),
  (⟨(some "176/48/1/205/0"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/46"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/78"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/99"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/118"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/130"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/1/205/155"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/168"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/1"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/7"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/18"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/27"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/32"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/36"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/38"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/39"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/42/0"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/1/205/42/46"), (some "206/48/71/202/46"), (some ⟨2019, 9, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/1/205/42/78"), (some "206/55/83/202/46"), (some ⟨2026, 11, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/55/83/202/46", ⟨2026, 11, 9, by decide +kernel⟩, ⟨["176/48/1/205/42/78", "176/48/1/205/42/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 11, 9, by decide +kernel⟩], 1),
  (⟨(some "176/48/1/205/42/99"), (some "206/55/83/202/46"), (some ⟨2026, 11, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/55/83/202/46", ⟨2026, 11, 9, by decide +kernel⟩, ⟨["176/48/1/205/42/78", "176/48/1/205/42/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 11, 9, by decide +kernel⟩], 1),
  (⟨(some "176/48/7/205/46"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/78"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/99"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/118"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/130"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/143"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/155"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/168"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/1"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/7"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/7/205/18"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/27"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/32"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/36"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/38"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/39"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/42"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/44"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/47"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/57"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/58"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/60"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/7/205/62"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/69"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/72"), (some "206/50/4/202/46"), (some ⟨2021, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/0"), (some "206/48/80/202/46/172"), (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/143"), (some "206/48/80/202/46/177"), (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/7/205/60"), (some "206/48/80/202/46/179"), (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/130"), (some "206/52/1/202/78/46/172"), (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/143"), (some "206/52/2/202/46/46/172"), (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/143"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/155"), (some "206/52/2/202/46/46/177"), (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/168"), (some "206/52/1/202/78/46/177"), (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/1"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/7"), (some "206/52/2/202/46/46/179"), (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/7"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/18"), (some "206/53/66/202/46/46/172"), (some ⟨2024, 12, 5, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/18"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/27/0"), (some "206/52/1/202/78/46/179"), (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/27/0"), (some "206/51/97/202/46"), (some ⟨2022, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/27/46"), (some "206/52/1/202/78/46/179"), (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/27/78"), (some "206/52/1/202/78/46/179"), (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/27/99"), (some "206/51/97/202/46/0"), (some ⟨2022, 12, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/27/118"), (some "206/51/97/202/46/0"), (some ⟨2022, 12, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32/0"), none, (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
