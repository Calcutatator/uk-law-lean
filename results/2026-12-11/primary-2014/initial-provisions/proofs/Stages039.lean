import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/347/429/305/422/1"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/305/422/17"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/305/422/30"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/305/422/49"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/149"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/254"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/284"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/305"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/318"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/331"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/347"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/347/429/318/422/363"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/318/422/1"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/149"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/254"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/284"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/305"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/318"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/331"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/347"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/363"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/1"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/347/429/331/422/17"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/30"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/49"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/61"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/75"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/87"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/102"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/119"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/134"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/150"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/331/422/176"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/347/422/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/347/429/347/422/149"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/347/422/254"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/149"), (some "417/154/247/386/149/390"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/0"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/284"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/305"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/318"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/331"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/363/422/347"), none, (some ⟨2014, 6, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/347/429/1"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/0"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/149"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/363/430/254"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/284"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/305"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/318"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/331"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/347"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/363"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/1"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/17"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/30"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/49"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/61"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/363/430/75"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/87"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/102"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/119"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/134"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/150"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/176"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/189"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/201"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/214"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/229"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/237"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/363/430/242"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/247"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/430/251"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/429/422/0"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/429/422/149"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/429/422/254"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/429/422/284"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/363/429/422/305"), (some "417/155/42/386/149"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/331"), (some "417/154/271/386/149/383"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/347"), (some "417/154/271/386/149/388"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/17"), (some "417/154/271/386/149/390"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/254"), (some "417/154/271/386/149/392"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/17/430/0"), (some "417/154/139/386/149/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "417/154/139/386/254"), (some ⟨2015, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "416/153/17/430/149/254"), (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/149/284"), (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/149/305"), (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/254"), (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/284"), (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/305"), (some "417/154/139/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/318"), (some "417/154/139/386/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/430/17"), (some "417/154/139/386/149/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/0"), (some "417/154/139/386/149/392"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
