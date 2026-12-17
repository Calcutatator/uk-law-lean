import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/21"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/23"), (some "313/116/6/257/105"), (some ⟨2025, 9, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/23"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/24"), (some "313/109/222/257/105"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/24"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/25"), (some "313/109/222/257/105"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/25"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/26"), (some "313/108/183/257/105/254"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/26"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/29"), (some "313/108/183/257/105/254"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/29"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/32"), (some "313/108/183/257/105/254"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/32"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/33"), (some "313/108/183/257/105/254"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/33"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/35"), (some "313/108/183/257/105/254"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/35"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/38"), (some "313/108/183/257/105/254"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/38"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/39"), (some "313/107/244/257/105/261"), (some ⟨2017, 10, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/302/39"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/302/41"), (some "256/107/105/302/54/0/259"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/259", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/41", "256/107/105/302/43", "256/107/105/302/45", "256/107/105/302/48", "256/107/105/302/50", "256/107/105/302/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/43"), (some "256/107/105/302/54/0/259"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/259", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/41", "256/107/105/302/43", "256/107/105/302/45", "256/107/105/302/48", "256/107/105/302/50", "256/107/105/302/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/45"), (some "256/107/105/302/54/0/259"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/259", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/41", "256/107/105/302/43", "256/107/105/302/45", "256/107/105/302/48", "256/107/105/302/50", "256/107/105/302/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/302/48"), (some "256/107/105/302/54/0/259"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/259", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/41", "256/107/105/302/43", "256/107/105/302/45", "256/107/105/302/48", "256/107/105/302/50", "256/107/105/302/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/50"), (some "256/107/105/302/54/0/259"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/259", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/41", "256/107/105/302/43", "256/107/105/302/45", "256/107/105/302/48", "256/107/105/302/50", "256/107/105/302/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/53"), (some "256/107/105/302/54/0/259"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/259", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/41", "256/107/105/302/43", "256/107/105/302/45", "256/107/105/302/48", "256/107/105/302/50", "256/107/105/302/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/54"), (some "256/107/105/302/54/0/261"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/261", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/54"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/302/55"), (some "256/107/105/302/54/0/263"), (some ⟨2017, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"256/107/105/302/54/0/263", ⟨2017, 7, 3, by decide +kernel⟩, ⟨["256/107/105/302/55"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "256/107/105/301/0/292/0"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/105"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/134"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/152"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/169"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/181"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/197"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/0/292/217"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/232"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/1"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/22"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/40"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/59"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/70"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/82"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/90"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/96"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/102"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/0"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/0/292/105"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/134"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/152"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/169"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/181"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/197"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/217"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/232"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/1"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/22"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/40"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/59"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/0/292/70"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/82"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/90"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/96"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/102"), (some "313/111/10/257/105/0/271"), (some ⟨2020, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/0/292/0"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/105"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/134"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/152"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/169"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/181"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/197"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/0/292/217"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/232"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/1"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/22"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/40"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/59"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/70"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/82"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/90"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/96"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/0/292/102"), (some "256/107/105/302/54/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/105/301/105/292/0"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/105/301/105/292/105"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/134"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/152"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/169"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/181"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/197"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/217"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/232"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/1"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/22"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/40"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/105/301/105/292/59"), (some "313/112/110/257/105"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
