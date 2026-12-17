import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/1/283/0"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/0"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/108"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/108"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/134"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/134"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/154"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/154"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/174"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/174"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/187"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/187"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/1/283/207"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/207"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/225"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/225"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/237"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/237"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/1"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/1"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/19"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/19"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/35"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/35"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/1/283/53"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/53"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/66"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/1/283/66"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/0"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/0"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/108"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/108"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/134"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/134"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/154"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/154"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/19/283/174"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/174"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/187"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/187"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/207"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/207"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/225"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/225"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/237"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/237"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/1"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/1"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/19/283/19"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/19"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/35"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/19/283/35"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/0"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/0"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/108"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/108"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/134"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/134"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/154"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/35/283/154"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/53/283/0"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/0"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/108"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/108"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/134"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/134"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/154"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/154"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/174"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/174"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/187"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/187"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/53/283/207"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/207"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/225"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/225"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/237"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/237"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/1"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/1"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/19"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/19"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/35"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/53/283/35"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/66/283/0"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/0"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/108"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/108"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/134"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/134"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/154"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/154"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/174"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/174"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/187"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/66/283/187"), (some "296/110/68/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
