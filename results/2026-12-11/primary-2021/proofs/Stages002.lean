import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/0/283/108/134"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/134"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/154/154"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/154/174"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/154/207"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/174"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/207"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/225"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/237"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/1"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/19"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/53"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/0/283/66"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 2),
  (⟨(some "256/110/0/289/0/283/108/108"), none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/108/108"), none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/187/108/253"), none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/187/108/253"), none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "256/110/0/289/0/283/35/154/253"), none, (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/108/108"), (some "256/110/0/290/103/0/275"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/88/134"), (some "256/110/0/290/103/0/276"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/0/0"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/108/283/0/108"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/0/187"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/0/225"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/134"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/154"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/187"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/207"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/237"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/1"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/19"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/35"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/66"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/108/283/88/0"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/97"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/105"), (some "256/110/0/290/103/134/266"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "256/110/0/290/103/134/266/270"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "256/110/0/290/103/134/266/270"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "256/110/0/289/108/283/108/35"), (some "256/110/0/290/103/134/266/271"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/225/134/258"), (some "256/110/0/290/103/134/266/271"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/78"), (some "256/110/0/290/103/134/266/271"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/106"), (some "256/110/0/290/103/134/266/271"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/108/237"), (some "256/110/0/290/103/187/260"), (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/108/1"), (some "256/110/0/290/103/187/260"), (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "256/110/0/290/103/187/260"), (some ⟨2021, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/108/283/108/105/258"), (some "256/110/0/290/103/187/260"), (some ⟨2022, 5, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/108/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/108/283/53"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/225"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/237"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/134/283/1"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/19"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/35"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/53"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/66"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/134/283/78"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/97/154"), (some "256/110/0/290/103/0/260"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/154/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/225"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/237"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/1"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/19"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/35"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/53"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/66"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/78"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/88"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/105"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/154/283/106"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/109"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/117"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/118"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/154/283/119"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/174/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
