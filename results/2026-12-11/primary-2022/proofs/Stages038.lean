import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/229"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/230"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/231"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/232"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/234"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/237"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/240"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/242"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/243"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/244"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/245"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/247"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/249"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/251"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/254"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/255"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/256"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/259"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/260"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/264"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/266"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/267"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/268"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/270"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/276"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/278"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/280"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/282"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/283"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/284"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/285"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/288"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/292"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/293"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/294"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/295"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/297"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/301"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/302"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/304"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/306"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/308"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/310"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/311"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/312"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/314"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/315"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/317"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/320"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/321"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/323"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/0"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/148"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/225"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/241"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/258"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/281"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/300"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/316"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/331"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/404/225/395/1"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/22"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/404/225/395/41"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/198/405/0"), (some "412/153/198/405/148/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/198/405/148/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/198/405/148"), (some "412/153/198/405/148/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/198/405/148/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/209/405/0"), (some "412/153/209/405/148/0"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/209/405/148/0", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/209"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/209/405/148"), (some "412/153/209/405/148/0"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/209/405/148/0", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/209"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/218/405/0"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/148"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/225"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/241"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/258"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/218/405/281"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/300"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/316"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/331"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/1"), (some "412/153/218/405/1/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/218/405/0"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/148"), (some "413/155/296/401/148/0"), (some ⟨2024, 5, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/155/296/401/148/0", ⟨2024, 5, 22, by decide +kernel⟩, ⟨["412/153/218/405/148", "412/153/218/405/1"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 5, 22, by decide +kernel⟩], 1),
  (⟨(some "412/153/218/405/225"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/241"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/258"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/281"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/300"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/218/405/316"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/331"), (some "413/155/296/401/148/148"), (some ⟨2024, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/218/405/1"), (some "413/155/296/401/148/0"), (some ⟨2024, 5, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/155/296/401/148/0", ⟨2024, 5, 22, by decide +kernel⟩, ⟨["412/153/218/405/148", "412/153/218/405/1"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2024, 5, 22, by decide +kernel⟩], 1),
  (⟨(some "412/153/219/405/0"), (some "413/153/5/401/225"), (some ⟨2022, 10, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/5/401/225", ⟨2022, 10, 3, by decide +kernel⟩, ⟨["412/153/219"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2022, 10, 3, by decide +kernel⟩], 1),
  (⟨(some "412/153/219/405/148"), (some "413/153/5/401/225"), (some ⟨2022, 10, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/5/401/225", ⟨2022, 10, 3, by decide +kernel⟩, ⟨["412/153/219"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2022, 10, 3, by decide +kernel⟩], 1),
  (⟨(some "412/153/219/405/0"), (some "412/153/219/405/148/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/219/405/148"), (some "412/153/219/405/148/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/221/405/0"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/148"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/225"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/241"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/221/405/258"), (some "413/154/329/401/148"), (some ⟨2023, 2, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/329/401/148", ⟨2023, 2, 27, by decide +kernel⟩, ⟨["412/153/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
