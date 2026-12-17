import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/162"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/166"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/168"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/169"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/170"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/171"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/172"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/173"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/178"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/179"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/180"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/182"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/183/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/183/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/184"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/185"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/186"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/187"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/188"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/190"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/191"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/192/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/192/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/200"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/201"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/208"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/209"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/210"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/211"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/212/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/212/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/231"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/232"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/233"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/234"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/235"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/236"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/238"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/239"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/240"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/241"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/243"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/244"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/245"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/246"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/248"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/249"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/250"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/251"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/252"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/253"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/257"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/260"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/262"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/265"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/266"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/267"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/268"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/269"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/270"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/273"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/274"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/276"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/277"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/279"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/282"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/283"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/284"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/285"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/286"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/288"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/289"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/290"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/291"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/292"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/294"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/302"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/303"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/304"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/305"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/308"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/309"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/311"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/312"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/313"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/314"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/315"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/316"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/322"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/326"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/327"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/328"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/329"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/330"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/331"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/333"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
