import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/97/289/0/283/134"), none, (some ⟨2025, 3, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/154"), none, (some ⟨2025, 3, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/174"), none, (some ⟨2025, 3, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/187"), none, (some ⟨2025, 3, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/207"), none, (some ⟨2025, 3, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/225"), none, (some ⟨2025, 3, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/0"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/108"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/134"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/154"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/174"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/187"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/97/289/0/283/207"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/225"), none, (some ⟨2025, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/0"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/108"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/134"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/154"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/174"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/187"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/207"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/0/283/225"), none, (some ⟨2024, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/105/290/0"), (some "296/110/51/287/108"), (some ⟨2021, 12, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/105/290/108"), (some "296/110/51/287/108"), (some ⟨2021, 12, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/105/290/134"), (some "296/110/51/287/108"), (some ⟨2021, 12, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/106/290/0"), (some "296/110/3/287/108"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/110/3/287/108", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/106/290/0", "295/110/106/290/108", "295/110/106/290/134", "295/110/106/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/106/290/108"), (some "296/110/3/287/108"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/110/3/287/108", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/106/290/0", "295/110/106/290/108", "295/110/106/290/134", "295/110/106/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/106/290/134"), (some "296/110/3/287/108"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/110/3/287/108", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/106/290/0", "295/110/106/290/108", "295/110/106/290/134", "295/110/106/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/106/290/154"), (some "296/110/3/287/108"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/3/287/108", ⟨2021, 10, 1, by decide +kernel⟩, ⟨["295/110/106/290/0", "295/110/106/290/108", "295/110/106/290/134", "295/110/106/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/290/123"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨none, (some "296/111/92/287/108/258"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "295/110/118/290/125/154/253"), (some "296/111/92/287/134"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/290/127"), (some "296/111/92/287/108/260"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/260", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/127"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/0"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/108"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/134"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/118/289/237/283/154"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/174"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/187"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/207"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/225"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/237"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/1"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/19"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/35"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/53"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/66"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/289/237/283/78"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/118/289/237/283/88"), (some "296/111/92/287/108/253"), (some ⟨2022, 2, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/92/287/108/253", ⟨2022, 2, 23, by decide +kernel⟩, ⟨["295/110/118/290/123", "295/110/118/289/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/290/139"), (some "296/110/32/287/108"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/32/287/108", ⟨2021, 11, 1, by decide +kernel⟩, ⟨["295/110/118/290/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/118/290/0"), (some "296/110/203/287/174/0/253"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/0"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/108"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/134"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/154"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/174"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/187"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/207"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/225"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/237"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/118/289/0/283/1"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/19"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/35"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/53"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/66"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/78"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/88"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/97"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/105"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/106"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/109"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/117"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/118/289/0/283/118"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/119"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/123"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/125"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/127"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/128"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/130"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/131"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/135"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/139"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/142"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/143"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/118/289/0/283/144"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/145"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/147"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/148"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/150"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/152"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/155"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/158"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/160"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/161"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/162"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/118/289/0/283/165"), (some "296/110/203/287/174/0/258"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
