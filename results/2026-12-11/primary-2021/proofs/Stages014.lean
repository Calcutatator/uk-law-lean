import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/237/290/235"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/236"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/238"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/0"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/108"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/134"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/154"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/174"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/187"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/207"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/225"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/237"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/1/289/283/1"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/19"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/35"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/53"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/66"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/78"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/88"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/97"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/289/283/105"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/0"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/108"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/134"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/1/290/154"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/174"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/187"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/207"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/225"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/237"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/1"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/19"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/35"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/53"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/66"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/78"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/1/290/88"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/97"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/105"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/106"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/109"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/117"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/118"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/119"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/123"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/125"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/127"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/128"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/1/290/130"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/131"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/135"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/139"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/142"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/143"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/144"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/1/290/145"), none, (some ⟨2022, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/0"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/108"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/134"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/154"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/66/290/174"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/187"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/207"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/225"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/237"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/1"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/19"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/35"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/53"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/66"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/78"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/88"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/66/290/105"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/106"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/290/109"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/0/283/0"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/0/283/108"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/0/283/134"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/0/283/154"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/108/283/0"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/108/283/108"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/108/283/134"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/108/283/154"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/66/289/108/283/174"), (some "291/113/228/287/108"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/207"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/237"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/105"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/106"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/109"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/117"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/118"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/123"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/125"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/127"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/128"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/130"), (some "291/110/159/287/108"), (some ⟨2021, 12, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
