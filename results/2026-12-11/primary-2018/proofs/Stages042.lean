import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/132"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/133"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/134"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/137"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/141"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/146"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/147"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/148"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/149"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/150"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/151"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/152"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/154"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/156"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/157"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/158"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/159"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/160"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/161"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/162"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/163"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/165"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/166"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/167"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/168"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/169"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/170"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/171"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/173"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/174"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/176"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/177"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/178"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/179"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/180"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/181"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/182"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/183"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/184"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/185"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/187"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/188"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/189"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/190"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/191"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/192"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/193"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/194"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/195"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/196"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/198"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/199"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/200"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/201"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/202"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/203"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/204"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/205"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/206"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/207"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/209"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/210"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/211"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/212"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/213"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/214"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/215"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/216"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/217"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/218"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/220"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/221"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/222"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/223"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/224"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/225"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/226"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/227"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/228"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/229"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/231"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/232"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/233"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/234"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/124/539/235"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/236"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/237"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/238"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/239"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/240"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/242"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/243"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/244"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/245"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/246"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/247"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
