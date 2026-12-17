import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/105/292/70"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/82"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/90"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/96"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/0"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/105"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/134"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/152"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/169"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/181"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/197"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/217"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/105/292/232"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/1"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/22"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/40"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/59"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/70"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/82"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/90"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/96"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/0"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/105"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/134"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/134/292/152"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/169"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/181"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/197"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/217"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/232"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/1"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/22"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/40"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/59"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/70"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/82"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/134/292/90"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/96"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/102"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/103"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/106"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/119"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/120"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/122"), (some "313/115/51/257/105/279"), (some ⟨2024, 11, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"313/115/51/257/105/279", ⟨2024, 11, 29, by decide +kernel⟩, ⟨["256/107/105/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/0"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/105"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/134"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/152"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/134/292/169"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/181"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/197"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/217"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/232"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/1"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/22"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/40"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/59"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/70"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/82"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/90"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/134/292/96"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/102"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/103"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/106"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/119"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/120"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/122"), (some "313/115/241/257/105/0/280"), (some ⟨2024, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/134/292/0"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/105"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/134"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/152"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/169"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/134/292/181"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/197"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/217"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/232"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/1"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/22"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/40"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/59"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/70"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/82"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/90"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/96"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/134/292/102"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/103"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/106"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/119"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/120"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/134/292/122"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/152/292/0"), (some "313/108/183/257/105/259"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/152/292/105"), (some "313/108/183/257/105/259"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/152/292/134"), (some "313/108/183/257/105/259"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/152/292/0"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/152/292/105"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/152/292/134"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
