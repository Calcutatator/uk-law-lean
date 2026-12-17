import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/139"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/140"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/143"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/146"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/147"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/148"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/150"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/153"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/154"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/156"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/157"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/158"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/159"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/161"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/164"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/165"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/167"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/170"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/171"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/172"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/173"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/174"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/175"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/176"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/178"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/179"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/180"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/182"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/184"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/185"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/187"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/188"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/189"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/190"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/192"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/193"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/195"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/198"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/199"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/200"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/203"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/205"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/206"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/208"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/211"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/213"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/216"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/218"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/220"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/221"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/223"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/224"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/226"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/227"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/228"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/229"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/230"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/233"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/235"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/237"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/0/292/239"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/242"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/245"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/248"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/0/292/250"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/0"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/301/105/292/105"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/301/105/292/169"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/301/105/292/197"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/301/105/292/217"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/301/105/292/232"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/301/105/292/70"), (some "307/108/121/298/105/259/273"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/108/121/298/105/259/273", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/301/105/292/0", "306/107/134/301/105/292/105", "306/107/134/301/105/292/169", "306/107/134/301/105/292/197", "306/107/134/301/105/292/217", "306/107/134/301/105/292/232", "306/107/134/301/105/292/70"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/1"), (some "307/108/121/298/105/259/274"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/82"), (some "307/108/121/298/105/259/275"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/1"), none, (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/143"), (some "307/108/121/298/134/0/263/273"), (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/134/0/263/273", ⟨2018, 3, 22, by decide +kernel⟩, ⟨["306/107/134/301/105/292/143", "306/107/134/301/105/292/157/0", "306/107/134/301/105/292/157/105/259"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "307/108/121/298/134/0/263/273"), (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/134/0/263/273", ⟨2018, 3, 22, by decide +kernel⟩, ⟨["306/107/134/301/105/292/143", "306/107/134/301/105/292/157/0", "306/107/134/301/105/292/157/105/259"], []⟩, none, .qualified⟩], .targetUnresolved, [], 1),
  (⟨(some "306/107/134/301/105/292/226"), (some "307/108/121/298/134/0/263/274"), (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/108/121/298/134/0/263/274", ⟨2018, 3, 22, by decide +kernel⟩, ⟨["306/107/134/301/105/292/226", "306/107/134/301/105/292/230/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/301/105/292/230/0"), (some "307/108/121/298/134/0/263/274"), (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"307/108/121/298/134/0/263/274", ⟨2018, 3, 22, by decide +kernel⟩, ⟨["306/107/134/301/105/292/226", "306/107/134/301/105/292/230/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/301/105/292/230/134"), (some "307/108/121/298/134/0/263/275"), (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/134"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/152"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/181"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/1"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/22"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/40"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/59"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/82"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/90"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/96"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/102"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/103"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/106"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/119"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/120"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/122"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
