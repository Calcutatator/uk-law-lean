import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/0/549/0"), (some "497/139/0/549/18/0"), (some ⟨2018, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/0", ⟨2018, 1, 24, by decide +kernel⟩, ⟨["497/139/0/549/18", "497/139/0/549/0", "497/139/0/549/460", "497/139/0/549/479", "497/139/0/549/1", "497/139/0/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/135"), (some "497/139/0/549/18/135"), (some ⟨2018, 3, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/135", ⟨2018, 3, 24, by decide +kernel⟩, ⟨["497/139/0/549/135", "497/139/0/549/252", "497/139/0/549/364", "497/139/0/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/252"), (some "497/139/0/549/18/135"), (some ⟨2018, 3, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/135", ⟨2018, 3, 24, by decide +kernel⟩, ⟨["497/139/0/549/135", "497/139/0/549/252", "497/139/0/549/364", "497/139/0/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/364"), (some "497/139/0/549/18/135"), (some ⟨2018, 3, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/135", ⟨2018, 3, 24, by decide +kernel⟩, ⟨["497/139/0/549/135", "497/139/0/549/252", "497/139/0/549/364", "497/139/0/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/412"), (some "497/139/0/549/18/135"), (some ⟨2018, 3, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/135", ⟨2018, 3, 24, by decide +kernel⟩, ⟨["497/139/0/549/135", "497/139/0/549/252", "497/139/0/549/364", "497/139/0/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/426"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/549/440"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/549/460"), (some "497/139/0/549/18/0"), (some ⟨2018, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/0", ⟨2018, 1, 24, by decide +kernel⟩, ⟨["497/139/0/549/18", "497/139/0/549/0", "497/139/0/549/460", "497/139/0/549/479", "497/139/0/549/1", "497/139/0/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/479"), (some "497/139/0/549/18/0"), (some ⟨2018, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/0", ⟨2018, 1, 24, by decide +kernel⟩, ⟨["497/139/0/549/18", "497/139/0/549/0", "497/139/0/549/460", "497/139/0/549/479", "497/139/0/549/1", "497/139/0/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/1"), (some "497/139/0/549/18/0"), (some ⟨2018, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/0", ⟨2018, 1, 24, by decide +kernel⟩, ⟨["497/139/0/549/18", "497/139/0/549/0", "497/139/0/549/460", "497/139/0/549/479", "497/139/0/549/1", "497/139/0/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/18"), (some "497/139/0/549/18/0"), (some ⟨2018, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/0", ⟨2018, 1, 24, by decide +kernel⟩, ⟨["497/139/0/549/18", "497/139/0/549/0", "497/139/0/549/460", "497/139/0/549/479", "497/139/0/549/1", "497/139/0/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/0/549/32"), (some "497/139/0/549/18/0"), (some ⟨2018, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/0/549/18/0", ⟨2018, 1, 24, by decide +kernel⟩, ⟨["497/139/0/549/18", "497/139/0/549/0", "497/139/0/549/460", "497/139/0/549/479", "497/139/0/549/1", "497/139/0/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 24, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/0/548/0/539/0"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/135"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/252"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/364"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/412"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/426"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/440"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/460"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/479"), (some "497/139/0/549/18/252"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/0/549/426"), (some "565/139/2/498/135/494"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/494", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/549/426", "497/139/0/549/440"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/549/440"), (some "565/139/2/498/135/494"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/494", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/549/426", "497/139/0/549/440"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/0"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/0/548/0/539/135"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/252"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/364"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/412"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/426"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/440"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/460"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/0/548/0/539/479"), (some "565/139/2/498/135/500"), (some ⟨2019, 1, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/139/2/498/135/500", ⟨2019, 1, 26, by decide +kernel⟩, ⟨["497/139/0/548/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "497/139/135/549/135"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/252"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/364"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 17 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/426"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/440"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/460"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/479"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/1"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/18"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/32"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/47"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/64"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/89"), (some "565/143/335/498/460/600"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/102"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/113"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 23 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/124"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/136"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/153"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/164"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/175"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/186"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/197"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/208"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/219"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/230"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/241"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/253"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 24 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/264"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/275"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/286"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/297"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/308"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/319"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/342"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/365"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/365"), (some "565/143/335/498/412"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/376"), (some "565/143/335/498/412"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 22 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/387"), (some "565/143/335/498/412"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/398"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/398"), (some "565/143/335/498/412"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/404"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/404"), (some "565/143/335/498/412"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/408"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/410"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/411"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/0"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/364"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/412"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/413/0"), (some "565/143/335/498/460/494"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 20 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/413/135"), (some "565/143/335/498/460/500"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/413/252"), (some "565/143/335/498/460/500"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/415"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/416"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/417"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/418"), (some "565/143/335/498/460/503"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/419"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/420"), (some "565/143/335/498/460/506"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/421"), (some "565/143/335/498/460/509"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/422"), (some "565/143/335/498/460/509"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/425"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/432"), none, (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 18 := by decide +kernel
