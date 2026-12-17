import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/127"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/128"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/129"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/130"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/131"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/132"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/133"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/134"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/135"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/136"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/138"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/139"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/140"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/141"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/142"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/143"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/144"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/145"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/146"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/147"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/150"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/151"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/152"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/158"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/159"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/160"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/161"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/162"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/163"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/164"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/166"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/167"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/168"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/169"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/170"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/171"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/172"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/173"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/174"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/175"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/177"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/178"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/179"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/180"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/181"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/182"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/183"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/184"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/185"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/186"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/188"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/189"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/190"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/191"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/192"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/193"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/194"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/195"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/196"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/197"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/199"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/200"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/201"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/202"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/203"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/204"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/205"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/206"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/207"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/208"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/210"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/211"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/212"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/213"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/214"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/215"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/216"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/217"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/0"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/148"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/225"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/241"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/258"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/281"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/148/395/300"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/316"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/331"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/1"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/148/395/22"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/241/395/148"), (some "390/153/7/357/148/365"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/241/395/225"), (some "390/153/7/357/148/365"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/241/395/241"), (some "390/153/7/357/148/365"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/241/395/258"), (some "390/153/7/357/148/365"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/405/0"), (some "390/153/7/357/148/353"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/405/148"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/405/225"), (some "390/153/7/357/148/362"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
