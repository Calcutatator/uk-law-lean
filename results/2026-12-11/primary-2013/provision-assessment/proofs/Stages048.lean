import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/261"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/262"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/263"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/266"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/267"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/269"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/270"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/271"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/272"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/273"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/276"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/277"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/278"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/280"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/281"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/283"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/284"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/285"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/287"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/288"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/289"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/292"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/293"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/295"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/297"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/298"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/299"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/300"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/301"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/302"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/303"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/306"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/308"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/311"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/312"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/316"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/318"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/321"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/323"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/324"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/325"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/326"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/327"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/330"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/331"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/332"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/333"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/334"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/335"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/337"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/341"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/342"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/343"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/2"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/4"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/6"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/7"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/8"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/10"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/11"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/12"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/13"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/14"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/16"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/17"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/18"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/20"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/21"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/22"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/23"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/24"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/25"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/27"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/29"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/30"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/31"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/32"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/34"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/35"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/36"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/37"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/38"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/39"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/41"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/43"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/44"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/45"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/46"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/47"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/48"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/49"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/50"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/51"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/53"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/54"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/55"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
