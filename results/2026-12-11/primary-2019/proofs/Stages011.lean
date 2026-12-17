import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/27"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/32"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/36"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/38"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/39"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/42"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/44"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/47"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/57"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/58"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/60"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/62"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/64"), (some "206/48/107/202/46"), (some ⟨2020, 1, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/107/202/46", ⟨2020, 1, 15, by decide +kernel⟩, ⟨["176/48/39/199/0", "176/48/39/205/0", "176/48/39/205/46", "176/48/39/205/78", "176/48/39/205/99", "176/48/39/205/118", "176/48/39/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 15, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/67"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/69"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/72"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/76"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/79"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/82"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/84"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/86"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/88"), (some "206/51/56/202/46/172"), (some ⟨2022, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/51/56/202/46/172", ⟨2022, 6, 24, by decide +kernel⟩, ⟨["176/48/39/205/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 24, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/90"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/91"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/92"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/95"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/98"), none, (some ⟨2022, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/109"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/117"), (some "206/49/108/202/46/177"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/108/202/46/177", ⟨2021, 1, 14, by decide +kernel⟩, ⟨["176/48/39/205/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 14, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/119"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/120"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/121"), (some "206/49/108/202/46/179"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/108/202/46/179", ⟨2021, 1, 14, by decide +kernel⟩, ⟨["176/48/39/205/121"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 14, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/123"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/124"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/125"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/126"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/127"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/128"), (some "206/52/65/204"), (some ⟨2023, 9, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/128"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/129"), (some "206/52/65/204"), (some ⟨2023, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/131"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/132"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/133"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/135"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/136"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/137"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/139"), (some "206/52/65/204"), (some ⟨2023, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/140"), (some "206/49/108/202/46/180"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/108/202/46/180", ⟨2021, 1, 14, by decide +kernel⟩, ⟨["176/48/39/205/140"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 14, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/141"), (some "206/49/108/202/46/181"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/108/202/46/181", ⟨2021, 1, 14, by decide +kernel⟩, ⟨["176/48/39/205/141"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 14, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/142"), (some "206/52/65/204"), (some ⟨2023, 12, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/144"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/145"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/146"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/147"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/148"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/149"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/150"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/151"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/152"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/153"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/156"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/157"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/159"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/160"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/161"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/162"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/164"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/165"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/166"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/167"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/5"), (some "206/49/108/202/46/182"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/108/202/46/182", ⟨2021, 1, 14, by decide +kernel⟩, ⟨["176/48/39/205/5"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 14, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/8"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/9"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/10"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/11"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/12"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/14"), none, (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/15"), none, (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/16"), none, (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/16"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/17"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/19"), (some "206/52/65/204"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/20"), (some "206/52/65/204"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "206/49/141/202/46/172"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/21/0/177"), (some "206/49/141/202/46/177"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/22"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/23"), (some "206/52/65/204"), (some ⟨2023, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/24"), (some "206/52/65/204"), (some ⟨2023, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/26"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/0"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/46/46"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/78/78"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/78/99"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/78/118"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/78/143"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/78/155"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
