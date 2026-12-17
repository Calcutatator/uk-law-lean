import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/134/429/254/422/134"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/150"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/176"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/189"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/201"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/214"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/229"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/237"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/242"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/254/422/247"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/284/422/0"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/284/422/149"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/134/429/284/422/254"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/284/422/284"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/284/422/305"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/305/422/0"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/305/422/149"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/305/422/254"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/305/422/284"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/305/422/305"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/305/422/318"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/0/383"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/149/388"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/254/388"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "387/153/134/429/318/422/284/388"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "387/153/134/429/318/422/318/388"), none, (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/0/388"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/149/383"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/254/383"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "387/153/134/429/318/422/284/383"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "387/153/134/429/318/422/318/383"), none, (some ⟨2015, 2, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/0"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/149"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/254"), (some "417/153/36/386/149/0/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/430/284"), (some "417/154/254/386/149/149/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/284"), (some "417/153/36/386/254"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/305"), (some "417/154/254/386/149/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/305"), (some "417/153/36/386/254"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/318"), (some "417/154/254/386/149/149/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/318"), (some "417/153/36/386/254"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/331"), (some "417/154/254/386/149/149/392"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/331"), (some "417/153/36/386/254"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/347"), (some "417/153/36/386/149/0/392"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "417/153/36/386/149/0/394"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "416/153/149/430/363/284/383"), (some "417/153/36/386/331"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/1"), (some "417/153/36/386/149/0/396"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/430/17/0"), (some "417/154/254/386/149/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/305"), (some "417/154/254/386/149/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/318"), (some "417/154/254/386/149/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/149"), (some "417/154/254/386/149/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/254"), (some "417/154/254/386/149/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/284"), (some "417/154/254/386/149/149/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/149"), (some "417/153/36/386/284/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/254"), (some "417/153/36/386/284/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/17/284"), (some "417/153/36/386/284/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/30/0"), (some "417/154/254/386/149/149/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/30/318"), (some "417/154/254/386/149/149/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/30/331"), (some "417/154/254/386/149/149/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/430/30/1"), (some "417/154/254/386/149/149/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "417/154/254/386/149/149/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "417/153/36/386/284/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "416/153/149/430/49"), (some "417/153/36/386/318"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/61"), (some "417/153/36/386/149/0/398"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/75"), (some "417/154/254/386/254/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/87"), (some "417/154/254/386/254/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/87"), (some "417/153/36/386/284/390"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/102/0"), (some "417/154/254/386/284/0/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/102/0"), (some "417/153/36/386/284/392"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/102/149"), (some "417/153/36/386/149/0/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/102/254"), (some "417/153/36/386/149/0/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/430/102/284"), (some "417/153/36/386/149/0/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/102/305"), (some "417/153/36/386/149/0/400"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/119"), (some "417/153/36/386/149/0/402"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/134"), (some "417/153/36/386/149/0/407"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/150"), (some "417/153/36/386/149/0/409"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/176"), (some "417/153/36/386/149/0/411"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/189"), (some "417/153/36/386/149/0/413"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/201"), (some "417/153/36/386/149/0/415"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/214"), (some "417/153/36/386/149/0/419"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/229"), (some "417/153/36/386/149/0/421"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/237"), (some "417/153/36/386/149/0/425"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/242"), (some "417/153/36/386/149/0/426"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "416/153/149/430/247"), (some "417/153/36/386/305"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/258"), (some "417/154/254/386/305/149/383"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/262"), (some "417/154/254/386/305/149/388"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/430/263"), (some "417/154/254/386/305/149/390"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/0"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/149"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/254"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/284"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/305"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/318"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/0/422/331"), (some "417/153/36/386/149/0/383"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "416/153/149/429/149/422/0"), (some "417/153/36/386/149/0/388"), (some ⟨2014, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
