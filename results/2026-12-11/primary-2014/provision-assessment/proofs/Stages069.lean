import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/275"), (some "443/159/301/392/257/415/445"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/279"), (some "443/159/301/392/257/415/445"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/283"), (some "443/159/301/392/257/415/445"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/320"), (some "443/159/301/392/257/415/446"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/321"), (some "443/159/301/392/257/415/446"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/323"), (some "443/159/301/392/257/415/446"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/324"), (some "443/159/301/392/257/415/446"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/340"), (some "443/159/301/392/257/415/447"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/361"), (some "443/159/301/392/257/415/450"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/370"), (some "443/159/301/392/257/415/451"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/376"), (some "443/159/301/392/257/415/452"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/383"), (some "443/159/301/392/257/415/453"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/385/0"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/385/257"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/385/287"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/22/0"), (some "443/159/301/392/257/415/454"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/22/152"), (some "443/159/301/392/257/415/454"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/2"), (some "443/159/301/392/257/415/455"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/11/0"), (some "443/159/301/392/257/415/456"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/159/301/392/257/415/456"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/15/0"), (some "443/159/301/392/257/415/457"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/15/287/398"), (some "443/159/301/392/257/415/457"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/20"), (some "443/159/301/392/257/415/458"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/159/301/392/257/415/459"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/29"), (some "443/159/301/392/257/415/460"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/0"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/257"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/38"), (some "443/159/301/392/257/415/461"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/48"), (some "443/159/301/392/257/415/462"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/51"), (some "443/159/301/392/257/415/462"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/53"), (some "443/159/301/392/257/415/462"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/59"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/61"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/62"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/63"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/65"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/66"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/67"), (some "443/159/301/392/257/415/463"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/159/301/392/287/398/408"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/374"), (some "443/159/301/392/287/398/409"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/381"), (some "443/159/301/392/287/398/410"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/385/0"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/385/152"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/328"), (some "443/159/320/392/152/396"), (some ⟨2017, 3, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/159/320/392/152/396", ⟨2017, 3, 6, by decide +kernel⟩, ⟨["442/156/179/435/335/428/328"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/158/4/392/152/406/408"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/257/352/394"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/335"), (some "443/158/4/392/152/406/410"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/31/0"), (some "443/158/4/392/152/406/411"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/31/287"), (some "443/158/4/392/152/406/444"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/0"), (some "443/158/4/392/152/406/445"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/257"), (some "443/158/4/392/152/406/446"), (some ⟨2016, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/257/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 4),
  (⟨(some "442/156/179/435/335/428/257/257"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/257/322"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/257/335"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/257/352/394"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/287"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/308"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/322"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/369"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/1/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/1/287"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/32/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/32/257"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/64"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/78/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/137"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/153"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/179"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/192"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/204"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/217"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/232"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/240"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/245"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/250"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/254"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/258"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/261"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/265"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/266"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/271"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/285"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/288"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/291"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/294"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/296"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/297"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/298"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/300"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/304"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/305"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
