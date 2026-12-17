import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/40"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/59"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/59"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/70"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/70"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/82"), (some "313/111/10/257/105/105/254"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"313/111/10/257/105/105/254", ⟨2020, 9, 29, by decide +kernel⟩, ⟨["256/107/105/302/82"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 9, 29, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/82"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/90"), (some "313/111/10/257/105/105/259"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"313/111/10/257/105/105/259", ⟨2020, 9, 29, by decide +kernel⟩, ⟨["256/107/105/302/90"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 9, 29, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/90"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/96"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/96"), (some "313/111/10/257/105/0/263"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/96"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/102"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/102"), (some "313/111/10/257/105/0/265"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/102"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/103"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/103"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/106"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/106"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/119"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/119"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/120"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/120"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/122"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/122"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/123"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/123"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/125"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/125"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/127"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/127"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/128"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/128"), (some "313/111/10/257/105/0/267"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/128"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/130"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/130"), (some "313/111/10/257/105/0/269"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/130"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/132"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/132"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/135"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/136"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/137"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/139"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/140"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/143"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/146"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/147"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/148"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/150"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/153"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/154"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/156"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/157"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/158"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/159"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/161"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/164"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/165"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/167"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/170"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/171"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/172"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/173"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/174"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/175"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/176"), (some "313/115/51/257/105/254"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/254", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/176"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/176"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/178"), (some "313/115/51/257/105/259"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/259", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/178"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/178"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/179"), (some "313/115/51/257/105/261"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/261", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/179"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/179"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/180"), (some "313/115/51/257/105/263"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/263", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/180"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/180"), (some "313/115/241/257/105/0/254"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/180"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/182"), (some "313/115/51/257/105/265"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/265", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/182"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/182"), (some "313/115/241/257/105/0/259"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/182"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/184"), (some "313/115/51/257/134/254"), (some ⟨2025, 8, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/134/254", ⟨2025, 8, 29, by decide +kernel⟩, ⟨["256/107/105/302/184"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/184"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/185"), (some "313/115/51/257/105/267"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/267", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/185"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/185"), (some "313/115/241/257/105/0/261"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/185"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/187"), (some "313/115/51/257/105/269"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/269", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/187"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/187"), (some "313/115/241/257/105/0/263"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/187"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/188"), (some "313/115/241/257/105/105/254"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"313/115/241/257/105/105/254", ⟨2024, 9, 13, by decide +kernel⟩, ⟨["256/107/105/302/188"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 9, 13, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/188"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/189"), (some "313/115/51/257/105/271"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/271", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/189"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/189"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/190"), (some "313/115/51/257/105/273"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/273", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/190"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/190"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/192"), (some "313/115/51/257/105/278"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/278", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/192"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/192"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/193"), (some "313/115/51/257/105/280"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/280", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/193"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/302/193"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/195"), (some "313/115/51/257/105/282"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/282", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/302/195"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
