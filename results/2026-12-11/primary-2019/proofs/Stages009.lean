import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/32/0"), (some "206/52/2/202/78"), (some ⟨2023, 5, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32/0"), none, (some ⟨2022, 1, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32/46"), (some "206/52/2/202/46/46/180"), (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32/78"), (some "206/50/116/202/46/0"), (some ⟨2022, 1, 22, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32/143"), (some "206/50/116/202/46/0"), (some ⟨2022, 1, 22, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/32/99"), (some "206/52/2/202/78/0"), (some ⟨2023, 5, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/36"), (some "206/53/66/202/46/46/177"), (some ⟨2024, 12, 5, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/36"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/38"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/39"), (some "206/50/3/202/46"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/39"), (some "206/49/140/202/46"), (some ⟨2020, 5, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/42/0"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/42/46"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/42/99"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/42/78"), (some "206/50/3/202/78"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/47"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/58"), (some "206/51/70/202/46/46/172"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/60"), (some "206/48/94/202/78"), (some ⟨2020, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/62"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/64"), (some "206/48/94/202/46"), (some ⟨2019, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/67"), (some "206/49/140/202/46"), (some ⟨2020, 5, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/67"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/69"), (some "206/48/96/202/78"), (some ⟨2020, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/76"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/79"), (some "206/48/96/202/78"), (some ⟨2020, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/84"), (some "206/51/70/202/46/46/177"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/86"), (some "206/51/70/202/46/46/179"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/88"), (some "206/49/77/202/46"), (some ⟨2020, 11, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/92"), (some "206/49/77/202/46"), (some ⟨2020, 11, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/95"), (some "206/51/70/202/46/46/180"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/100"), (some "206/50/63/202/46"), (some ⟨2021, 7, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/50/63/202/46", ⟨2021, 7, 17, by decide +kernel⟩, ⟨["176/48/27/205/100"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 17, by decide +kernel⟩], 1),
  (⟨(some "176/48/27/205/101"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/106"), (some "206/48/94/202/46"), (some ⟨2019, 12, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/114"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/115"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/117"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/119"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/120"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/121"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/123"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2024, 12, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2023, 2, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), (some "206/49/140/202/46"), (some ⟨2020, 5, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/133"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/133"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/118"), (some "206/53/66/202/46/46/180"), (some ⟨2024, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/168"), none, (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/46"), (some "206/52/2/202/46/46/182"), (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/78"), (some "206/52/2/202/46/46/183"), (some ⟨2023, 5, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/99"), (some "206/52/1/202/46/46/177"), (some ⟨2023, 2, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/0"), (some "206/52/1/202/78/46/181"), (some ⟨2023, 2, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/130"), (some "206/51/70/202/46/46/182"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/168"), (some "206/49/140/202/46"), (some ⟨2020, 5, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/168"), none, (some ⟨2019, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/204/46/198/168"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/0"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/27/205/46"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/78"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/118"), none, (some ⟨2019, 11, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/27/205/112"), (some "206/55/73/202/46"), (some ⟨2026, 11, 2, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/128"), (some "206/52/43/202/46"), (some ⟨2023, 7, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/52/43/202/46", ⟨2023, 7, 3, by decide +kernel⟩, ⟨["176/48/32/205/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/0"), none, (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/46"), (some "206/51/169/202/46/46/177"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/118"), (some "206/51/169/202/46/46/179"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/130"), (some "206/51/169/202/46/46/180"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/143"), (some "206/51/169/202/46/46/181"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/1"), (some "206/51/169/202/46/46/182"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/7"), (some "206/51/169/202/46/46/183"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/32/205/18"), (some "206/51/169/202/46/46/184"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/27"), (some "206/51/169/202/46/46/185"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/32"), (some "206/51/169/202/46/46/190"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/38/0"), (some "206/51/169/202/46/46/191"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/38/46"), (some "206/51/169/202/46/46/191"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/46"), (some "206/51/169/202/46/46/192"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/130"), (some "206/51/169/202/46/46/192"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/143"), (some "206/51/169/202/46/46/192"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/155"), (some "206/51/169/202/46/46/192"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/168"), (some "206/51/169/202/46/46/192"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/1"), (some "206/51/169/202/46/46/192"), (some ⟨2022, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/78"), (some "206/49/74/202/46/172"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/172", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/32/205/99"), (some "206/49/74/202/46/177"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/177", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/155"), (some "206/49/74/202/46/179"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/179", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/155"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/168"), (some "206/49/74/202/46/180"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/180", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/168"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/36"), (some "206/49/74/202/46/181"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/181", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/36"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/100"), (some "206/49/74/202/46/182"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/182", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/100"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/101"), (some "206/49/74/202/46/183"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/183", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/101"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/106"), (some "206/49/74/202/46/184"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/184", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/109"), (some "206/49/74/202/46/185"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"206/49/74/202/46/185", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/109"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "176/48/32/205/112"), (some "206/49/74/202/46/190"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/190", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/113"), (some "206/49/74/202/46/191"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/191", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/114"), (some "206/49/74/202/46/192"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/192", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/114"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/119/78"), (some "206/49/74/202/46/193"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"206/49/74/202/46/193", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/119/78"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
