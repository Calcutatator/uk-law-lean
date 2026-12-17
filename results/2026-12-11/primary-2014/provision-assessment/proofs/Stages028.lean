import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/436/184/308"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/185"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/185"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/186"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/187"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/189"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/189"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/190"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/191"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/193"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/193"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/194"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/436/195"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/197"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/198"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/199"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/200"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/201"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/202"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/203"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/205"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/206"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/207"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/208"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/436/208"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "393/156/90/436/209/287/394"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/210"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/210"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/211"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/212"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/212"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/215"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/215"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/216"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/436/216"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/218"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/218"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/219"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/220"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/221"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/222"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/224"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/224"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/226"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/228"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/230"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/436/231"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/231"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/233"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/233"), none, (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/234"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/235"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/236"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/238"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/238"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/436/238"), none, (some ⟨2014, 11, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/0"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/152"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/435/0/428/257"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/287"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/308"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/322"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/335"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/352"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/0/428/369"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/0"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/152/0"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/152/152"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/152/257"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/257"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/435/152/428/287"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/308"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/322"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/335"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/352"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/369"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/1/0"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/1/152"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/18"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/32"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/52"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/64"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "393/156/90/435/152/428/78"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/122"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/137"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/153"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/179"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/192"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/217"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/232"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/240"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/245"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/250"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "393/156/90/435/152/428/254"), (some "437/157/19/392/152/0"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
