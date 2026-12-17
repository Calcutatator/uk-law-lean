import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/134/206/466/130/475", ⟨2011, 10, 31, by decide +kernel⟩, ⟨["507/134/43/500/69/495/189"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/254/466/130/480", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/81"], []⟩, none, .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/69/495/202"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/189"), (some "508/134/206/466/130/475"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/500/81/495/130"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/374"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/392"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/433"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/447"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/1"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/17"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/30"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/69"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/95"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/106/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/106/374"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/117"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/131"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/153"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/287/130"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/332/130"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/332/374"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/332/392"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/343/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/399"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/425"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/426"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/427"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/428"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/429"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/439/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/453"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/4"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/8"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/9"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/48"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/49"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/60"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/61"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/78"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/91"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/101"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/104"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/108"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/110"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/111"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/112"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/114"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/119"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/146"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/147"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/148/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/156"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/157"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/158"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/159"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/160"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/163"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/165"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/174"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/176"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/183/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/192/130"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/194"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/195"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/196"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/198"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/199"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/203"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/205"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/207"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/212/130"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/212/271"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/212/374"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/214"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/215"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/218"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/219"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/220"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/221"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/222"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/223"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/225"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/226"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/228"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/229"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/258/470"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/295"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/296"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/297"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/298"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/300"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/301"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/306"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/307"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/317"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/318"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
