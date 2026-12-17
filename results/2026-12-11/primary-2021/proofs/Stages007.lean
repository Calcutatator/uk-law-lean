import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/134/290/108"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/134"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/154"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/174"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/187"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/207"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/225"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/237"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/1"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/19"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/35"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/53"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/134/290/66"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/78"), (some "256/110/134/290/106/0"), (some ⟨2021, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/88"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/97"), (some "256/110/134/290/106/0"), (some ⟨2021, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/105"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/106"), (some "256/110/134/290/106/0"), (some ⟨2021, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/109"), (some "256/110/134/290/106/0"), (some ⟨2021, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/0"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/108"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/134"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/154"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/0"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/134/289/174/283/108"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/134"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/154"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/174"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/187"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/207"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/225"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/237"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/1"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/174/283/19"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/130"), (some "300/111/239/255/108"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/130"), (some "256/110/134/290/106/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/134/289/187/283/0"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/108"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/134"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/154"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/174"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/187"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/207"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/225"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/237"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/1"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/19"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/35"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/134/289/187/283/53"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/66"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/78"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/88"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/97"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/105"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/106"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/109"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/117"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/118"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/119"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/123"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/134/289/187/283/125"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/127"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/289/187/283/128"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/0"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/108"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/134"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/154"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/174"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/187"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/207"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/225"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/237"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/1"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/19"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/35"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/53"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/66"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/78"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/88"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/97"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/105"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/106"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/109"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/117"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/118"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/119"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/123"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/125"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/127"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/128"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/130"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/131"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/135"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/139"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/142"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/154/290/143"), (some "256/110/154/290/230/108"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
