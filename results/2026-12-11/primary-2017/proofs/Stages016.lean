import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/143/105"), (some "313/108/143/257/105/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/143/134"), (some "313/108/143/257/105/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/143/152"), (some "313/108/143/257/105/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/143/169"), (some "313/108/143/257/105/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/146"), (some "313/108/143/257/105/278"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/147/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/147/105"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/147/134"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/147/152"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/147/169"), (some "313/108/143/257/105/280"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/147/181"), (some "313/108/143/257/105/280"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/148"), (some "313/108/143/257/105/282"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/150/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/105"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/134"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/152"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/169"), (some "313/108/143/257/105/284"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/181"), (some "313/108/143/257/105/284"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/197"), (some "313/108/143/257/105/284"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/150/217"), (some "313/108/143/257/105/284"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/153"), (some "313/108/143/257/105/286"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/105"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/134"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/154/152"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/169"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/181"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/197"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/217"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/154/232"), (some "313/107/247/257/105/263"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/156"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/157/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/157/134"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/157/105"), (some "313/108/143/257/105/289"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/158"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/159"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/161/152"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/161/152"), (some "313/107/247/257/105/265"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/164"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/165"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/167"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/170"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/171"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/172"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/173"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/174"), (some "313/107/247/257/105/267"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/175"), (some "313/108/143/257/105/291"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/176"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/178/134"), (some "313/108/143/257/105/295"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/179"), (some "313/108/143/257/105/297"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/180"), (some "313/108/143/257/105/300"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/182"), (some "313/107/247/257/134/254"), (some ⟨2017, 11, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/184"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/185"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/187"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/188"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/189"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/190"), (some "313/108/143/257/105/304"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/192"), (some "313/108/143/257/105/305"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/193"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/195"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/198"), (some "313/108/143/257/105/308"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/199"), (some "313/108/143/257/105/308"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/200"), (some "313/108/143/257/105/308"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/203"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/205"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/206"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/208"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/211"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/213"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/216"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/218"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/220"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/221"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/223"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/224"), (some "313/108/143/257/105/312"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/226"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/227"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/228"), (some "313/107/247/257/105/269"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/229"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/230"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/233"), (some "313/108/143/257/105/314"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/233"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/302/235"), (some "313/107/247/257/105/271"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/302/237"), (some "313/107/247/257/134/259"), (some ⟨2017, 11, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/105"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/134"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/152"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/169"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/181"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/197"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/217"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/232"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/1"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/22"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
