import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/157"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/158"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/159"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/161"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/164"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/165"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/167"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/170"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/171"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/172"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/173"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/174"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/175"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/176"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/178"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/179"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/180"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/182"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/184"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/185"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/187"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/188"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/189"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/190"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/192"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/193"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/195"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/198"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/199"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/200"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/203"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/205"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/206"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/208"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/211"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/213"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/216"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/218"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/220"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/221"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/224"), (some "307/112/201/298/152/278"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/226"), (some "307/112/201/298/152/278"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/227"), (some "307/112/201/298/152/278"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/228"), (some "307/112/201/298/152/278"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/229"), (some "307/112/201/298/152/278"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/0"), (some "307/108/213/298/134/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/254", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/0", "306/107/120/302/105", "306/107/120/302/134", "306/107/120/302/152", "306/107/120/302/169", "306/107/120/302/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/105"), (some "307/108/213/298/134/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/254", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/0", "306/107/120/302/105", "306/107/120/302/134", "306/107/120/302/152", "306/107/120/302/169", "306/107/120/302/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/134"), (some "307/108/213/298/134/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/254", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/0", "306/107/120/302/105", "306/107/120/302/134", "306/107/120/302/152", "306/107/120/302/169", "306/107/120/302/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/152"), (some "307/108/213/298/134/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"307/108/213/298/134/254", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/0", "306/107/120/302/105", "306/107/120/302/134", "306/107/120/302/152", "306/107/120/302/169", "306/107/120/302/181"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/169"), (some "307/108/213/298/134/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"307/108/213/298/134/254", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/0", "306/107/120/302/105", "306/107/120/302/134", "306/107/120/302/152", "306/107/120/302/169", "306/107/120/302/181"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/181"), (some "307/108/213/298/134/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"307/108/213/298/134/254", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/0", "306/107/120/302/105", "306/107/120/302/134", "306/107/120/302/152", "306/107/120/302/169", "306/107/120/302/181"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/197"), (some "307/108/213/298/134/259"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/259", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/197", "306/107/120/302/217"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/217"), (some "307/108/213/298/134/259"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [⟨"307/108/213/298/134/259", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/197", "306/107/120/302/217"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/1"), (some "307/107/253/298/105/254"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/254", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/22"), (some "307/107/6/298/105/254"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/6/298/105/254", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/22"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/22"), (some "307/107/253/298/105/259"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/259", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/22"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/40"), (some "307/107/253/298/105/261"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/261", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/59"), (some "307/108/213/298/134/261"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/261", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/59"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/70"), (some "307/108/213/298/152/254"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/152/254", ⟨2018, 4, 16, by decide +kernel⟩, ⟨["306/107/120/302/70"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/82"), (some "307/108/213/298/105/254"), (some ⟨2018, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/105/254", ⟨2018, 1, 30, by decide +kernel⟩, ⟨["306/107/120/302/82"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/82"), (some "307/108/213/298/152/259"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/152/259", ⟨2018, 4, 16, by decide +kernel⟩, ⟨["306/107/120/302/82"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/82"), (some "307/107/253/298/105/263"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/90"), (some "307/108/213/298/105/259"), (some ⟨2018, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/90"), (some "307/108/213/298/134/263"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/263", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/90"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/96"), (some "307/108/213/298/134/265"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/265", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/96"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/96"), (some "307/107/253/298/105/265"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/265", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/96"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/103"), (some "307/108/213/298/134/267"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/106"), (some "307/108/213/298/134/267"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/213/298/134/267"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/120/302/119/169"), (some "307/108/213/298/105/261"), (some ⟨2018, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/105/261", ⟨2018, 1, 30, by decide +kernel⟩, ⟨["306/107/120/302/119/169"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/120"), (some "307/108/213/298/134/269"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/122"), (some "307/108/213/298/134/271"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/123"), (some "307/108/213/298/134/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/273", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/123"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/125"), (some "307/108/213/298/134/278"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/127"), (some "307/108/213/298/134/280"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/213/298/134/280", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/127"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/130"), (some "303/107/160/298/105/254"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/132"), (some "307/108/213/298/134/282"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/282", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/132"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/135"), (some "303/107/160/298/105/259"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/136/0"), (some "307/108/213/298/134/284"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/284", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/136/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/136/105"), (some "307/108/213/298/134/286"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/286", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/136/105", "306/107/120/302/136/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/136/152"), (some "307/108/213/298/134/286"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/286", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/136/105", "306/107/120/302/136/152"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/137/0"), (some "307/108/213/298/134/289"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/289", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/137/0", "306/107/120/302/137/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/137/197"), (some "307/108/213/298/134/289"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/289", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/137/0", "306/107/120/302/137/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/137/105"), (some "307/108/213/298/134/291"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/213/298/134/291", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/137/105", "306/107/120/302/137/134"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/137/134"), (some "307/108/213/298/134/291"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/213/298/134/291", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/137/105", "306/107/120/302/137/134"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/137/152"), (some "303/107/160/298/105/261"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/139"), (some "307/108/213/298/134/295"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/295", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/139"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/140/0"), (some "307/108/213/298/134/297"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/134/297", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/140/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "307/108/213/298/134/300"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/108/213/298/134/300", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/140/105", "306/107/120/302/140/169", "306/107/120/302/140/181", "306/107/120/302/140/197", "306/107/120/302/140/217", "306/107/120/302/140/232", "306/107/120/302/140/1", "306/107/120/302/140/22"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "306/107/120/302/140/134"), (some "303/107/160/298/105/263"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/143"), (some "307/108/213/298/134/304"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/108/213/298/134/304", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/143"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/146"), (some "307/107/6/298/105/259"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/6/298/105/259", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/146"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/146"), (some "307/107/253/298/105/267"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/267", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/146"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/147"), (some "307/107/253/298/105/269"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/269", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/302/147"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/148"), (some "307/108/213/298/134/305"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/108/213/298/134/305", ⟨2018, 1, 31, by decide +kernel⟩, ⟨["306/107/120/302/148"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/302/148/152"), (some "307/108/213/298/105/263"), (some ⟨2018, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/108/213/298/105/263", ⟨2018, 1, 30, by decide +kernel⟩, ⟨["306/107/120/302/148/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
