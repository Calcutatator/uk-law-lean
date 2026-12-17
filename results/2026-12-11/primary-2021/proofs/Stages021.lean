import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/289/0/283/225"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/237"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/35/253"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/78/0"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/78/134"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/106"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/0"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/207/0"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/207/134"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/19"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/66"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/88"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/289/0/283/108"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/134"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/154"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/174"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/187"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/225"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/237"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/1"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/35"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/53"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/78"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/97"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/289/0/283/105"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/106"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/109"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/289/108"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/108"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/108"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/225/290/0"), (some "279/110/225/290/187/0"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/225/290/187/0", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/225/290/108"), (some "279/110/225/290/187/0"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/225/290/187/0", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/225/290/134"), (some "279/110/225/290/187/0"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/225/290/187/0", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/225/290/154"), (some "279/110/225/290/187/0"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/225/290/187/0", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/225/290/174"), (some "279/110/225/290/187/0"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/225/290/187/0", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/225/290/187"), (some "279/110/225/290/187/0"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/225/290/187/0", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/110/134/290/0"), (some "294/110/134/290/134/134"), none, (some [.england]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "294/110/134/290/108"), (some "294/110/134/290/134/134"), none, (some [.england]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "294/110/134/290/134"), (some "294/110/134/290/134/108"), (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"294/110/134/290/134/108", ⟨2021, 10, 20, by decide +kernel⟩, ⟨["294/110/134/290/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 20, by decide +kernel⟩], 1),
  (⟨(some "294/110/134/290/0"), (some "296/111/33/255/108"), (some ⟨2022, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"296/111/33/255/108", ⟨2022, 3, 1, by decide +kernel⟩, ⟨["294/110/134/290/0", "294/110/134/290/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "294/110/134/290/108"), (some "296/111/33/255/108"), (some ⟨2022, 3, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [⟨"296/111/33/255/108", ⟨2022, 3, 1, by decide +kernel⟩, ⟨["294/110/134/290/0", "294/110/134/290/108"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/290/36"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/237/283/0"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/237/283/108"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/237/283/134"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/237/283/154"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/237/283/174"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/237/283/187"), (some "280/111/132/255/108"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/33"), (some "296/111/9/287/108/253"), (some ⟨2022, 10, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/34"), (some "296/111/9/287/108/258"), (some ⟨2022, 10, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/37"), (some "296/111/9/287/108/260"), (some ⟨2022, 10, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/38"), (some "296/111/9/287/108/262"), (some ⟨2022, 10, 14, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/177"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/178"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/179"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/181"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/183"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/184"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/185"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/186"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/188"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/190"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/192"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/196"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/198"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/199"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/201"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/202"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/205"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/206"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/208"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/209"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/210"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/211"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/213"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/215"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/217"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/218"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/220"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/222"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/226"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/227"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/228"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/229"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/230"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/231"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/232"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/233"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/235"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/236"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/238"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/240"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/241"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/242"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/245"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/246"), (some "280/111/107/255/134/253"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
