import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/19/283/174"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/187"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/0"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/108"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/134"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/154"), (some "256/110/0/290/103/207"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/108"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/134"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/154"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/174"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/187"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/0"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/35/283/207"), none, (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/225"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/237"), (some "256/110/0/290/103/0/266"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/0"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/108"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/134"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/154"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/174"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/187"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/207"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/225"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/237"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/53/283/1"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/19"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/53/283/35"), (some "256/110/0/290/103/207"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/110/0/289/66/283/0"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/108"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/134"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/154"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/174"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/187"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/207"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/225"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/66/283/237"), (some "256/110/0/290/103/134/285"), (some ⟨2021, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/106"), (some "300/110/42/255/108/253"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"300/110/42/255/108/253", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/290/106", "256/110/0/290/109", "256/110/0/290/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/290/109"), (some "300/110/42/255/108/253"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"300/110/42/255/108/253", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/290/106", "256/110/0/290/109", "256/110/0/290/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/290/117"), (some "300/110/42/255/108/253"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"300/110/42/255/108/253", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/290/106", "256/110/0/290/109", "256/110/0/290/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/290/123"), (some "300/110/120/255/154/253"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/125"), (some "300/110/120/255/154/253"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/127"), (some "300/110/120/255/154/253"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/128"), (some "300/110/120/255/154/253"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/130"), (some "300/110/120/255/108/253"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/131"), (some "300/110/120/255/154/258"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "300/110/120/255/187/253"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "256/110/0/290/135/134"), (some "300/110/120/255/108/258"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/139"), (some "300/110/120/255/187/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/142"), (some "300/110/120/255/187/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/143"), (some "300/110/120/255/187/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/144"), (some "300/110/120/255/187/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/145"), (some "300/110/120/255/108/260"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/147"), (some "300/110/120/255/187/260"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/148"), (some "300/110/120/255/187/260"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/152"), (some "300/110/120/255/187/262"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/155"), (some "300/110/120/255/187/262"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/158"), (some "300/110/120/255/187/262"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/160"), (some "300/110/120/255/187/262"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/161"), (some "300/110/120/255/187/262"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/162"), (some "300/110/120/255/187/262"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/165"), (some "300/110/120/255/187/264"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "300/110/120/255/187/266"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "300/110/120/255/108/262"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "300/110/120/255/187/266"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "300/110/120/255/108/264"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "300/110/146/255/108/253"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "256/110/0/290/168/225"), (some "300/110/120/255/108/266"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/170"), (some "300/110/120/255/187/268"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/171"), (some "300/110/146/255/108/258"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/177"), (some "300/110/120/255/174"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/179"), (some "300/110/120/255/187/269"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/183"), (some "300/110/120/255/187/270"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/184"), (some "300/110/120/255/187/274"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/185"), (some "300/110/120/255/187/275"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/186"), (some "300/110/120/255/108/268"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/192"), (some "300/110/120/255/187/276"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/196"), (some "300/110/120/255/187/277"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/198"), (some "300/111/250/255/108/253"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/253", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/290/198"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/290/199"), (some "300/110/120/255/187/278"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/201"), (some "300/110/120/255/187/278"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/202"), (some "300/110/120/255/187/281"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/236"), (some "300/110/133/255/108/253"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/238"), (some "300/110/133/255/108/253"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/240"), (some "300/110/133/255/108/253"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/241"), (some "300/110/133/255/134/253"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/133/255/134/253", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/290/241", "256/110/0/290/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 5, by decide +kernel⟩], 1),
  (⟨(some "256/110/0/290/242"), (some "300/110/133/255/134/253"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/133/255/134/253", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/290/241", "256/110/0/290/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 5, by decide +kernel⟩], 1),
  (⟨(some "256/110/0/290/246"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/248"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/249"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/250"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/252"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/2"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/4"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/5"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/6"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/8"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
