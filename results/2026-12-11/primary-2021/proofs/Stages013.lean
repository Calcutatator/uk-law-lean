import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/154/290/187"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/207"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/225"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/237"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/1"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/19"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/35"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/53"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/66"), (some "291/112/140/287/134/253"), (some ⟨2023, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/112/140/287/134/253", ⟨2023, 11, 16, by decide +kernel⟩, ⟨["257/110/154/290/66"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 16, by decide +kernel⟩], 1),
  (⟨(some "257/110/154/290/78"), (some "291/112/140/287/134/258"), (some ⟨2023, 11, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"291/112/140/287/134/258", ⟨2023, 11, 16, by decide +kernel⟩, ⟨["257/110/154/290/78"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "257/110/154/290/78"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/88"), (some "291/112/140/287/134/260"), (some ⟨2023, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/112/140/287/134/260", ⟨2023, 11, 16, by decide +kernel⟩, ⟨["257/110/154/290/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 16, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/154/290/97"), (some "291/112/140/287/108"), (some ⟨2023, 11, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/112/140/287/108", ⟨2023, 11, 15, by decide +kernel⟩, ⟨["257/110/154/290/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 15, by decide +kernel⟩], 1),
  (⟨(some "257/110/154/290/105"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/106"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/109"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/117"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/118"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/119"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/123"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/125"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/127"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/128"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/130"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/154/290/131"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/135"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/139"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/142"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/143"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/144"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/145"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/147"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/148"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/150"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/152"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/155"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/154/290/158"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/160"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/161"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/162"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/165"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/167"), (some "291/110/137/287/108/253"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/168"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/0"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/108"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/134"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/154"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/174"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/154/289/0/283/187"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/207"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/225"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/237"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/1"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/19"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/35"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/53"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/66"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/0/283/78"), (some "291/110/137/287/108/258"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/108/283/0"), (some "291/110/137/287/108/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/108/283/108"), (some "291/110/137/287/108/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/154/289/108/283/134"), (some "291/110/137/287/108/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/289/108/283/154"), (some "291/110/137/287/108/260"), (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/0"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/167"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/168"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/170"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/171"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/175"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/176"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/177"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/178"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/179"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/237/290/196"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/199"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/201"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/202"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/242"), none, (some ⟨2023, 5, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/241"), (some "291/112/218/287/108"), (some ⟨2023, 3, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/112/218/287/108", ⟨2023, 3, 31, by decide +kernel⟩, ⟨["257/110/237/290/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "257/110/237/290/106"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/128"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/142"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/144"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/145"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/148"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/237/290/158"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/168"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/170"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/175"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/179"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/196"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/198"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/201"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/202"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/230"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/231"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/237/290/233"), none, (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
