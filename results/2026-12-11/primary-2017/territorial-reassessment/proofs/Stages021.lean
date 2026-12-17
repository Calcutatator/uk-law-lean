import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/123"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/125"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/127"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/128"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/130"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/132"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/135"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/136"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/137"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/139"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/140"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/146"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/147"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/148"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/150"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/153"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/154"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/156"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/134/301/105/292/158"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/159"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/161"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/164"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/165"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/167"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/170"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/171"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/172"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/173"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/174"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/175"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/176"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/178"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/179"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/180"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/182"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/184"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/185"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/187"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/188"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/189"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/190"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/192"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/193"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/195"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/198"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/199"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/200"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/203"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/205"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/206"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/208"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/211"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/213"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/216"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/218"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/220"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/221"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/223"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/224"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/228"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/229"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/230/105"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/233"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/235"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/237"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/239"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/242"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/245"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/248"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/250"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/251"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/252"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/2"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/3"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/5"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/7"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/9"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/11"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/14"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/16"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/18"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/21"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/23"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/24"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/25"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/26"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/29"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/32"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/33"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/35"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/38"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/39"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/41"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/43"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/105/292/45"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
