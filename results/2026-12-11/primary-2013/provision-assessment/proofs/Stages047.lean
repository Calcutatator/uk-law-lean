import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/265/370/113"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/115"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/120"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/121"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/123"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/124"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/125"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/126"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/127"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/128"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/130"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/131"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/265/370/133"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/134"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/135"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/136"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/137"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/140"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/141"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/142"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/145"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/147"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/154"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/157"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/265/370/158"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/159"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/160"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/161"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/162"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/163"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/165"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/166"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/167"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/168"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/169"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/171"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/265/370/172"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/173"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/174"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/175"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/177"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/180"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/181"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/183"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/184"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/185"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/186"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/187"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/265/370/188"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/265/370/189"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/0"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/143"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/222"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/249"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/265"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/279"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/294"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/310"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/329"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/1"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/15"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/28"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/40"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/52"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/69"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/82"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/98"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/112"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/129"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/144"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/164"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/176"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/190"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/194"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/200"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/207"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/211"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/214"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/218"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/223"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/229"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/233"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/236"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/239"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/279/370/241"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/242"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/243"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/245"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/247"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/250"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/251"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/254"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/256"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/258"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/259"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/279/370/260"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
