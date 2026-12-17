import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/152/301/181/292/135"), (some "307/107/37/298/152/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/136"), (some "307/107/37/298/152/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/137"), (some "307/107/37/298/152/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/164"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/165"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/167"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/170"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/171"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/184"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/211"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/213"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/220"), (some "307/107/37/298/169/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/152/302/119"), (some "307/107/231/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/123"), (some "307/107/15/298/105"), (some ⟨2018, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/167"), (some "307/107/231/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/180"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/182"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/184"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/185"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/187"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/188"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/195/0"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/0"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/105"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/152/301/169/292/134"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/152"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/169"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/181"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/197"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/217"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/232"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/1"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/22"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/40"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/59"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/169/292/70"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/152/301/181/292/173"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/179"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/185"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/193"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/237"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/301/181/292/242"), (some "307/107/144/298/105"), (some ⟨2017, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/152/302/134"), (some "307/107/37/298/105"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/0"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/105"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/134"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/152"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/169"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/181/302/181"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/197"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/217"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/232"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/1"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/22"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/40"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/59"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/70"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/82"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/90"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/96"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/181/302/102"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/103"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/106"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/119"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/120"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/122"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/123"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/125"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/127"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/128"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/302/130"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/301/0"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/181/301/105"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/301/134"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/181/301/152"), (some "307/107/20/298/105"), (some ⟨2017, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/302/22"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/0"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/105"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/134"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/152"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/169"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/181"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/197"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/217"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/197/301/70/292/232"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/197/301/70/292/1"), (some "307/107/118/298/105"), (some ⟨2017, 2, 24, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/301/22/292/134"), (some "307/108/163/298/105"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/125"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/127"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/128"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/130"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/132"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/135"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/136"), (some "307/108/162/257/105/254"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/137"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/1/302/139"), (some "307/108/162/257/105/265"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
