import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/207/283/187"), (some "296/110/247/287/108/154/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/6/154"), (some "296/110/193/287/108/0/253"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/16/108"), (some "296/110/193/287/108/0/258"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/20/108"), (some "296/110/193/287/108/0/260"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/23"), (some "296/110/193/287/108/0/262"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/28"), (some "296/110/193/287/108/108/253"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/41"), (some "296/110/193/287/108/108/258"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"296/110/193/287/108/108/258", ⟨2021, 5, 31, by decide +kernel⟩, ⟨["295/110/0/290/41"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2021, 5, 31, by decide +kernel⟩], 1),
  (⟨(some "295/110/0/290/43/108"), (some "296/110/193/287/108/0/264"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/43/187"), (some "296/110/193/287/108/0/264"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/44"), (some "296/110/193/287/108/108/260"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"296/110/193/287/108/108/260", ⟨2021, 5, 31, by decide +kernel⟩, ⟨["295/110/0/290/44"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/207/283/108"), (some "296/110/193/287/108/108/253"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/225/253"), (some "296/110/193/287/108/108/262"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"296/110/193/287/108/108/262", ⟨2021, 5, 31, by decide +kernel⟩, ⟨["295/110/0/289/207/283/225/253"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2021, 5, 31, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/28"), (some "296/110/216/287/108/253"), (some ⟨2021, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/39"), (some "296/113/166/287/108/253"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/253"), (some "280/113/236/255/108/253"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/0"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/108"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/134"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/154"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/174"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/187"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/207"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/225"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/237"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/1/283/1"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/1/283/19"), (some "296/113/166/287/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/0"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/108"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/134"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/154"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/174"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/187"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/207"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/225"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/237"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/1"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/19/283/19"), (some "280/113/236/255/108/258"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/117"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/118"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/119"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/123"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/125"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/127"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/128"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/130"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/131"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/135"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/142"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/134/290/143"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/144"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/145"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/147"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/148"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/150"), (some "296/110/191/287/108/253"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/152"), (some "296/110/191/287/108/258"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/155"), (some "296/110/191/287/108/258"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/0"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/108"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/134"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/154"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/134/290/158/174"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/187"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/207"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/134/290/158/225"), (some "296/110/191/287/108/260"), (some ⟨2021, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/0"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/0"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/0"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/108"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/108"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/108"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/134"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/134"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/154/290/134"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/154"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/154"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/154"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/174"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/174"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/174"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/187"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/187"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/187"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/207"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/207"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/154/290/207"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/225"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/225"), (some "296/110/189/287/108/258"), (some ⟨2021, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/290/225"), (some "296/110/189/287/108/260"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/0"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/108"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/134"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/154"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/174"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/187"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/207"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/154/289/283/225"), (some "296/110/189/287/108/253"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
