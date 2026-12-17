import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/221/405/281"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/300"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/316"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/331"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/0"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/148"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/225"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/241"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/0"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/148"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/225"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/241"), (some "412/153/221/405/300/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/221/405/258"), (some "412/153/221/405/300/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/281"), (some "412/153/221/405/300/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/300"), (some "412/153/221/405/300/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/316"), (some "412/153/221/405/300/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/331"), (some "412/153/221/405/300/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/0"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/148"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/225"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/404/395/241"), (some "412/153/221/405/300/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/223/405/0"), (some "412/153/223/405/281/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/223/405/281/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/223/405/148"), (some "412/153/223/405/281/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/223/405/281/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/223/405/225"), (some "412/153/223/405/281/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/223/405/281/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/223/405/241"), (some "412/153/223/405/281/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/223/405/281/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/223/405/258"), (some "412/153/223/405/281/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/223/405/281/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/223/405/281"), (some "412/153/223/405/281/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/223/405/281/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/228/225"), (some "421/155/162/401/148/353"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/242"), (some "421/155/162/401/148/365/375"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/244"), (some "421/155/162/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/244"), (some "421/155/162/401/148/365/376"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/245"), (some "421/155/162/401/148/365/377"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/247"), (some "421/155/162/401/148/365/378"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/251"), (some "421/155/162/401/148/365/415"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/259"), (some "421/155/162/401/148/365/416"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/260"), (some "421/155/162/401/148/365/417"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/264"), (some "421/155/162/401/148/365/418"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/155/162/401/148/365/379"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/0"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/148"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/225"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/241"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/258"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/281"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/300"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/316"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/331"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/1"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/241/395/22"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/41"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/61"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/79"), (some "421/155/162/401/148/365/423"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/270"), (some "421/155/162/401/148/362"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/241/225"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/225"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/241"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/300"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/316"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/22/241"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/225"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/41/241"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/258"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/225"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/241"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "412/153/226/404/258/395/93/281"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/93/300"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/93/316"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/126"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/137"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/165/0"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/165/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/176/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/300"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/187/0"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/187/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/198/0"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/198/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/209"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/218/0"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/218/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/219/0"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/219/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/226"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/229"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/230"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/231"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/232"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/234"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/240"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/243/0"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/243/148"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/247"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/254"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/255"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/256"), none, (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
