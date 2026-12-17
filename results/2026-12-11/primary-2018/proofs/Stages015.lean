import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/364/1"), (some "565/143/40/498/252/536/559"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/47"), (some "565/143/40/498/252/536/560"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/64"), (some "565/143/40/498/252/536/560"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/76"), (some "565/143/40/498/252/536/560"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/89"), (some "565/143/40/498/252/536/560"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/102"), (some "565/143/40/498/252/536/560"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/113"), (some "565/143/40/498/252/536/560"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/124/500"), (some "565/143/40/498/252/536/561"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/136"), (some "565/143/40/498/252/536/562"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/153"), (some "565/143/40/498/252/536/562"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "565/143/40/498/252/536/567"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/440"), (some "565/143/40/498/252/536/568"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/460"), (some "565/143/40/498/252/536/569"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/18/494"), (some "565/143/40/498/252/536/570"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/32/494"), (some "565/143/40/498/252/536/571"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/153/0"), (some "565/143/40/498/252/536/572"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/64/0"), (some "565/143/40/498/252/536/573"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/64/135"), (some "565/143/40/498/252/536/574"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/64/252"), (some "565/143/40/498/252/536/574"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/0"), (some "565/143/40/498/252/536/575"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/124/412/509/521"), (some "565/143/40/498/252/536/576"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/153/135/494/520"), (some "565/143/40/498/252/536/577"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/153/135/500/521"), (some "565/143/40/498/252/536/577"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/164"), (some "565/143/40/498/252/536/578"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/175/0"), (some "565/143/40/498/252/536/579"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/175/364"), (some "565/143/40/498/252/536/580"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/186/0"), (some "565/143/40/498/252/536/581"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "565/143/40/498/252/536/583"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "565/142/28/545/252/0/533"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/412"), (some "497/139/135/549/2/135"), (some ⟨2018, 3, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/135", ⟨2018, 3, 24, by decide +kernel⟩, ⟨["497/139/135/548/0/539/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "497/139/135/548/0/539/0"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/135"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/252"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/364"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/426"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/440"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/460"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/479"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/1"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/18"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/32"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/47"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/64"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/76"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/89"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/102"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/113"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/124"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/136"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/153"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/164"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/175"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/548/0/539/186"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/0"), (some "497/139/135/549/2/0"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/0", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["497/139/135/549/2", "497/139/135/549/0", "497/139/135/549/490", "497/139/135/549/491", "497/139/135/549/493", "497/139/135/549/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "497/139/135/549/135"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/252/549/0"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/135"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/252"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/364"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/412"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/252/549/426"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/440"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/460"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/479"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/1"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/18"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/32"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/47"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/64"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/76"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/89"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/102"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/252/549/113"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/124"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/136"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/153"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/164"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/549/175"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/0/539/0"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/0/539/135"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/0/539/252"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/0/539/364"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/135/539/0"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/135/539/135"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/252/548/135/539/252"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/135/539/364"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/135/539/412"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/252/548/135/539/426"), (some "497/139/252/549/153"), (some ⟨2018, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/252/549/153", ⟨2018, 6, 7, by decide +kernel⟩, ⟨["497/139/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "497/139/364/549/0"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/135"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/252"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/364"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/412"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/426"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/440"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/364/549/460"), (some "497/139/364/549/124/135"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
