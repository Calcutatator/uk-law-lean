import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/108/283/108"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/134"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/154"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/174"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/187"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/207"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/225"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/237"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/1"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/19"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/35"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/53"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/108/283/66"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/78"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/207"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/225"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/237"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/1"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/19"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/35"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/53"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/66"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/88"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/97"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/134/283/105"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/106"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/109"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/117"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/118"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/207"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/225"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/237"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/1"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/19"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/35"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/53"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/134/283/66"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/88"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/97"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/105"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/106"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/109"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/117"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/118"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/174"), (some "280/110/121/255/108/258"), (some ⟨2021, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/78"), (some "280/110/121/255/108/260"), (some ⟨2021, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/174"), (some "279/110/187/290/162/0/253/297"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/237"), (some "279/110/187/290/162/0/253/297"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/134/283/0"), (some "279/110/187/290/162/0/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/108"), (some "279/110/187/290/162/0/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/134"), (some "279/110/187/290/162/0/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/154"), (some "279/110/187/290/162/0/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/174"), (some "279/110/187/290/162/0/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/187"), (some "279/110/187/290/162/0/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/134/283/207"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/225"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/1"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/19"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/35"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/53"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/134/283/66"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/78"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/88"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/97"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/105"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/106"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/109"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/117"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/134/283/118"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/105"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/106"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/109"), none, (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/125"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/131"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/152"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/158"), none, (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/0"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/0"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/108"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/108"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/134"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/134"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/154"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/154"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/174"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/174"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/187"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/187"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/207"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/207"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/225"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/225"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/237"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/237"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/1"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/1"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
