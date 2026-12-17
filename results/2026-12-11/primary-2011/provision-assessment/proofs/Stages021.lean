import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"489/134/392/501/448/0", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/392/496/271", "489/134/392/501/445", "489/134/392/501/448", "489/134/392/501/449"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/405"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/406"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/407"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/409"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/410"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/411"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/412"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/414"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/416"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/418"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/420"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/421"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/422"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/424"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/425"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/426"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/427"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/428"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/429"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/431"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/434"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/435"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/436"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/437"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/438"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/439"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/440"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/441"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/443"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/445"), (some "489/134/392/501/448/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/392/501/448"), (some "489/134/392/501/448/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/392/501/449"), (some "489/134/392/501/448/0"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/392/500/495/0"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/130"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/271"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/374"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/500/495/392"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/404"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/419"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/433"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/447"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/1"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/17"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/30"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/43"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/54"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/69"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/81"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/500/495/95"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/106"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/117"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/500/495/131"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/0"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/130"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/271"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/374"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/392"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/404"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/419"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/433"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/447"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/1"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/17"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/30"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/43"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/54"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/69"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/81"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/95"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/106"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/117"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/131"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/153"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/164"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/177"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/189"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/202"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/217"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/230"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/242"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/256"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/272"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/287"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/299"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/310"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/321"), none, (some ⟨2012, 9, 3, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/332"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/332"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/343"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/343"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/354"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/365"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/372"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/375"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/378"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/380"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
