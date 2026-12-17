import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "437/153/94/386/305/149/411"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/305/149/413"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/285"), (some "437/153/94/386/305/149/415"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/294"), (some "437/153/94/386/305/149/419"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/305/149/421"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/297/388"), (some "437/153/94/386/305/149/425"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/303"), (some "437/153/94/386/305/149/426"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/311/388"), (some "437/153/94/386/305/149/428"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/312/0"), (some "437/153/94/386/305/149/432"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/312/254"), (some "437/153/94/386/305/149/432"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/312/305"), (some "437/153/94/386/305/149/432"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/314/388"), (some "437/153/94/386/305/149/433"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "437/153/94/386/305/149/438"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/305/149/442"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/305/149/444"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/320"), (some "437/153/94/386/305/149/458"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/305/149/459"), (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/331/383"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/149/305"), (some "437/153/94/386/331/383"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/384"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/254/254"), (some "437/153/94/386/331/388"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/389"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/331/390"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/311/383"), (some "437/153/94/386/331/391"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/331/422/331/383"), (some "437/153/94/386/331/392"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/312/149"), (some "437/153/94/386/331/393"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/312/284"), (some "437/153/94/386/331/393"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/312/318"), (some "437/153/94/386/331/393"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/347/383"), (some "437/153/94/386/331/394"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/314/383"), (some "437/153/94/386/331/395"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/363/383"), (some "437/153/94/386/331/396"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/397"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/1"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/17"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/30"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/49"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/331/422/61"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/75"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/87"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/102"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/119"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/134"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/150"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/176"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/189"), (some "437/153/94/386/331/398"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/399"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/214/383"), (some "437/153/94/386/331/400"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/317/383"), (some "437/153/94/386/331/401"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/331/422/229/383"), (some "437/153/94/386/331/402"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/403"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/237"), (some "437/153/94/386/331/407"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/408"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/242/383"), (some "437/153/94/386/331/409"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/324/149"), (some "437/153/94/386/331/410"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/324/254"), (some "437/153/94/386/331/410"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/411"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/325"), (some "437/153/94/386/331/412"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/326"), (some "437/153/94/386/331/412"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/327"), (some "437/153/94/386/331/412"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/255/383"), (some "437/153/94/386/331/413"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/331/422/329"), (some "437/153/94/386/331/414"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/258/388"), (some "437/153/94/386/331/415"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/336/284"), (some "437/153/94/386/331/418"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/262"), (some "437/153/94/386/331/419"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/263"), (some "437/153/94/386/331/419"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/337/383"), (some "437/153/94/386/331/420"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/421"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/338"), (some "437/153/94/386/331/424"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/269"), (some "437/153/94/386/331/425"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/272"), (some "437/153/94/386/331/425"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/426"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/331/428"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/429/331/422/282/388"), (some "437/153/94/386/331/432"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/291/383"), (some "437/153/94/386/331/433"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/293"), (some "437/153/94/386/331/438"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/442"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/297/383"), (some "437/153/94/386/331/444"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/153/94/386/331/458"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "437/153/94/386/331/459"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "436/153/318/429/331/422/305/318"), (some "437/153/94/386/347/383"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/302/149"), (some "437/153/94/386/347/388"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/317"), (some "437/153/94/386/347/390"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/319/284"), (some "437/153/94/386/347/392"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/429/331/422/329"), (some "437/153/94/386/347/394"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "436/153/318/430/0"), (some "437/153/361/386/318/383"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/149"), (some "437/153/361/386/318/388"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/254"), (some "437/153/361/386/318/388"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/318/430/0"), (some "443/154/121/386/149"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/1"), (some "437/153/46/386/149/383"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/17"), (some "437/154/285/386/149/407"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/30"), (some "437/154/285/386/149/409"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/49"), (some "437/154/285/386/149/411"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/61"), (some "437/153/46/386/149/388"), (some ⟨2014, 6, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/75"), (some "437/154/285/386/149/413"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/87"), (some "437/154/285/386/149/415"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "436/153/17/430/102"), (some "437/154/285/386/149/419"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
