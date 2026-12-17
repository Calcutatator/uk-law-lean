import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/472"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/480"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/482"), (some "565/142/28/545/252/0/529"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/482"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/484"), (some "565/142/28/545/252/0/529"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/484"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/485"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/487"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/488"), (some "565/142/28/545/252/0/531"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/488"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/489"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/489"), (some "565/144/478/498/252/533"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/489"), (some "565/144/477/498/252/533"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/144/476/498/252/533"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/144/475/498/135/533"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/144/474/498/252/533"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/144/473/498/252/533"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/143/41/498/252/533"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/143/40/498/252/533"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "565/142/28/545/252/0/533"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/489"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/490"), (some "497/139/135/549/2/0"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/0", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["497/139/135/549/2", "497/139/135/549/0", "497/139/135/549/490", "497/139/135/549/491", "497/139/135/549/493", "497/139/135/549/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/491"), (some "497/139/135/549/2/0"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/0", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["497/139/135/549/2", "497/139/135/549/0", "497/139/135/549/490", "497/139/135/549/491", "497/139/135/549/493", "497/139/135/549/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "497/139/135/549/493"), (some "497/139/135/549/2/0"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/0", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["497/139/135/549/2", "497/139/135/549/0", "497/139/135/549/490", "497/139/135/549/491", "497/139/135/549/493", "497/139/135/549/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "497/139/135/549/2"), (some "497/139/135/549/2/0"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/0", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["497/139/135/549/2", "497/139/135/549/0", "497/139/135/549/490", "497/139/135/549/491", "497/139/135/549/493", "497/139/135/549/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "497/139/135/549/4"), (some "497/139/135/549/2/0"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"497/139/135/549/2/0", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["497/139/135/549/2", "497/139/135/549/0", "497/139/135/549/490", "497/139/135/549/491", "497/139/135/549/493", "497/139/135/549/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "497/139/135/548/0/539/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/135"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/252"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/364"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/412"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/426"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/440"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 20 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/364/136"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/153"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/460"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/479"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/1"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/47"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/64"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/76"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/89"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/102"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/113"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/124/500"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 24 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/364/175"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/186"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/197"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/208"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/219"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/230"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/364/241"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨none, none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 6),
  (⟨(some "497/139/135/548/0/539/440"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/460"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/18/494"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/124/412/509/521"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 28 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/32/494"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/64/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/64/135"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/64/252"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/124/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/153/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/164"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/175/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/175/364"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/186/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/548/0/539/0"), (some "565/144/478/498/252/536/520"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/0"), (some "565/144/478/498/252/536/521"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 22 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/364/135"), (some "565/144/478/498/252/536/522"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/252"), (some "565/144/478/498/252/536/522"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/364"), (some "565/144/478/498/252/536/522"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/412"), (some "565/144/478/498/252/536/522"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/426"), (some "565/144/478/498/252/536/522"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/440"), (some "565/144/478/498/252/536/523"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/136"), (some "565/144/478/498/252/536/524"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/153"), (some "565/144/478/498/252/536/524"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/460"), (some "565/144/478/498/252/536/559"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/479"), (some "565/144/478/498/252/536/559"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/1"), (some "565/144/478/498/252/536/560"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/47"), (some "565/144/478/498/252/536/561"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/548/0/539/364/64"), (some "565/144/478/498/252/536/561"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/76"), (some "565/144/478/498/252/536/561"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/89"), (some "565/144/478/498/252/536/561"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/102"), (some "565/144/478/498/252/536/561"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/113"), (some "565/144/478/498/252/536/561"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/124/500"), (some "565/144/478/498/252/536/562"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/175"), (some "565/144/478/498/252/536/567"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/186"), (some "565/144/478/498/252/536/567"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/197"), (some "565/144/478/498/252/536/567"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/208"), (some "565/144/478/498/252/536/567"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/219"), (some "565/144/478/498/252/536/567"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/548/0/539/364/230"), (some "565/144/478/498/252/536/567"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
