import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/17/429/149/422/0"), (some "417/154/139/386/149/394/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/149"), (some "417/154/139/386/149/394/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/254"), (some "417/154/139/386/149/394/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/284"), (some "417/154/139/386/149/394/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/305"), (some "417/154/139/386/149/394/402"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/149"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/254"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/284"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/305"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/318"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/331"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/347"), (some "417/154/139/386/149/394/403"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/17/429/149/422/318/262"), (some "417/154/139/386/149/394/404"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/263"), (some "417/154/139/386/149/394/404"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/268"), (some "417/154/139/386/149/394/404"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/276/383"), (some "417/154/139/386/149/394/405"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/276/388"), (some "417/154/139/386/149/394/405"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/331"), (some "417/154/139/386/149/394/406"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/347"), (some "417/154/139/386/149/394/406"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/363"), (some "417/154/139/386/149/394/406"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/1"), (some "417/154/139/386/149/394/406"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/17"), (some "417/154/139/386/149/394/406"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/282"), (some "417/154/139/386/149/394/438"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/285"), (some "417/154/139/386/149/394/438"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/17/429/149/422/318/288"), (some "417/154/139/386/149/394/438"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/291"), (some "417/154/139/386/149/394/439"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/294/392"), (some "417/154/139/386/149/394/440"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/149/422/318/295"), (some "417/154/139/386/149/394/441"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/17/429/254/423/0"), (some "417/154/139/386/149/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/430/254/0"), (some "417/154/269/386/149/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/430/305/0"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/430/305/149"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/0"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/149"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/254"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/284"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/30/429/254/422/305"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/318"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/331"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/347"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/363"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/1"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/17"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/30"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/49"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/61"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/75"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/87"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/30/429/254/422/102"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/119"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/134"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/150"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/176"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/189"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/201"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/214"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/229"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/237"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/254/422/242"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/30/429/284"), (some "417/154/269/386/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "435/153/0/430/149"), (some "437/153/173/386/149/149"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/254"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/284"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/305"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/318"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/331"), (some "437/153/173/386/149/149"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/347"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/363"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/1"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/17"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/30"), (some "437/153/173/386/149/149"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/49"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "435/153/0/430/61"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/75"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/87"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/102"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/119"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/134"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/430/150"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/0"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/134/284"), (some "437/153/173/386/149/0"), (some ⟨2014, 8, 6, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/134/305"), (some "437/153/173/386/149/0"), (some ⟨2014, 8, 6, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/331"), (some "437/153/173/386/149/149"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/363"), (some "437/153/173/386/149/149"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "435/153/0/429/149/422/134/30"), (some "437/153/173/386/149/149"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/0"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/149"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/254"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/284"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/305"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/318"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/347"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/1"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/17"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/30"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "435/153/0/429/149/422/49"), (some "437/153/57/386/149"), (some ⟨2014, 5, 19, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
