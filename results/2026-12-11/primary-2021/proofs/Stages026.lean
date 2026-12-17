import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/154/289/283/237"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/1"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/19"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/35"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/53"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/66"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/78"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/88"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/0"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/108"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/134"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/154"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/154/289/283/174"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/187"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/207"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/225"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/237"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/1"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/19"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/35"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/53"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/66"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/78"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/88"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/154/289/283/0"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/108"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/134"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/154"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/174"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/187"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/207"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/225"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/237"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/1"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/19"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/35"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/154/289/283/53"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/66"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/78"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/88"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/290/0"), (some "296/111/55/287/134/253"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/290/0"), (some "296/111/55/287/134/253"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/290/108"), (some "296/111/55/287/134/258"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/290/108"), (some "296/111/55/287/134/258"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/0"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/0"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/108"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/108"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/207/289/283/134"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/134"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/154"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/154"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/174"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/174"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/187"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/187"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/207"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/207"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/225"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/225"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/207/289/283/237"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/237"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/1"), (some "296/111/55/287/134/260"), (some ⟨2022, 12, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/207/289/283/1"), (some "296/111/55/287/134/260"), (some ⟨2023, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/1/290/0"), (some "296/110/182/287/108/253"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/253", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/290/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/108"), (some "296/110/182/287/108/258"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/258", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/290/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/134"), (some "296/110/182/287/154/253"), (some ⟨2021, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/154/253", ⟨2021, 6, 30, by decide +kernel⟩, ⟨["295/110/1/290/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/154"), (some "296/110/182/287/108/260"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/260", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/290/154"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/174"), (some "296/110/182/287/108/262"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/262", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/290/174"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/187/0"), (some "296/110/182/287/134/253"), (some ⟨2021, 6, 1, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/134/253", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["295/110/1/290/187/0", "295/110/1/290/187/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/187/108"), (some "296/110/182/287/134/253"), (some ⟨2021, 6, 1, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/134/253", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["295/110/1/290/187/0", "295/110/1/290/187/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/187/134"), (some "296/110/182/287/108/264"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/264", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/290/187/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/1/290/207"), (some "296/110/182/287/134/258"), (some ⟨2021, 6, 1, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/134/258", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["295/110/1/290/207"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/35"), (some "296/110/182/287/154/258"), (some ⟨2021, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/154/258", ⟨2021, 6, 30, by decide +kernel⟩, ⟨["295/110/1/290/35"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/53"), (some "296/110/182/287/154/260"), (some ⟨2021, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/154/260", ⟨2021, 6, 30, by decide +kernel⟩, ⟨["295/110/1/290/53"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/66"), (some "296/110/182/287/154/262"), (some ⟨2021, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/154/262", ⟨2021, 6, 30, by decide +kernel⟩, ⟨["295/110/1/290/66"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/290/78"), (some "296/110/182/287/154/264"), (some ⟨2021, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/154/264", ⟨2021, 6, 30, by decide +kernel⟩, ⟨["295/110/1/290/78"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/0"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/108"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/134"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/154"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/174"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/187"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/207"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/1/289/0/283/225"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/0/283/237"), (some "296/110/182/287/108/266"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/266", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/108/283/0"), (some "296/110/182/287/108/268"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/268", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/108/283/108"), (some "296/110/182/287/108/268"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/268", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/108/283/134"), (some "296/110/182/287/108/268"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/268", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/108/283/154"), (some "296/110/182/287/108/268"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/268", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/108/283/174"), (some "296/110/182/287/108/268"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/268", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/108/283/187"), (some "296/110/182/287/108/268"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/268", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/134/283/0"), (some "296/110/182/287/108/269"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/269", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/134/283/108"), (some "296/110/182/287/108/269"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/269", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/134/283/134"), (some "296/110/182/287/108/269"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/269", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/1/289/134/283/154"), (some "296/110/182/287/108/269"), (some ⟨2021, 5, 6, by decide +kernel⟩), none, .whole⟩, [⟨"296/110/182/287/108/269", ⟨2021, 5, 6, by decide +kernel⟩, ⟨["295/110/1/289/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
