import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/128"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/130"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/132"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/135"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/136"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/137"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/139"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/140"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/143"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/146"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/147"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/148"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/150"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/153"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/154"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/156"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/157"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/158"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/159"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/161"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/164"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/165"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/167"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/170"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/171"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/172"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/197/292/0"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/105"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/134"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/152"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/169"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/181"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/197"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/217"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/232"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/1"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/22"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/40"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/59"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/70"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/82"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/90"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/96"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/102"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/103"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/106"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/119"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/120"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/122"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/123"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/125"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/127"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/128"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/130"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/132"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/135"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/136"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/137"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/139"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/140"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/143"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/146"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/147"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/148"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/150"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/153"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/154"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/156"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/157"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/158"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/159"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/161"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/197/292/164"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/165"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/167"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/170"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/171"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/197/292/172"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/0"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/105"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/134"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/152"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/169"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/181"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/0/301/217/292/197"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/217"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/232"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/1"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/22"), (some "313/108/140/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/0/301/217/292/0"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/105"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/134"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/152"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/169"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/181"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/0/301/217/292/197"), (some "256/107/0/302/220/105"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
