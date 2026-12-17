import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/174/283/225"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/237"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/1"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/19"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/35"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/53"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/66"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/78"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/88"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/97"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/105"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/106"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/174/283/109"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/187/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/187/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/187/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/187/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/187/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/187/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/207/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/207/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/207/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/207/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/207/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/207/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/207/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/225"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/237"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/1"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/237/283/0"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/108"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/134"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/154"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/174"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/187"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/207"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/225"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/237"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/1"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/19"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/35"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/237/283/53"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/66"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/78"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/88"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/97"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/105"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/106"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/109"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/117"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/118"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/119"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/123"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/237/283/125"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/127"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/128"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/130"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/131"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/135"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/139"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/142"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/143"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/144"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/145"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/147"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/237/283/148"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/150"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/152"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/155"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/158"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/160"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/161"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/162"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/165"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/167"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/168"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/170"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/237/283/171"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/237/283/175"), (some "256/110/0/290/103/0/264"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/225"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/237"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/1"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
