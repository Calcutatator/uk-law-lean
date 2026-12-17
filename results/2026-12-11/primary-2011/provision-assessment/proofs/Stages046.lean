import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/134/213/466/392", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/374/496/130", "507/134/374/501/17", "507/134/374/501/30", "507/134/374/501/43", "507/134/374/501/54", "507/134/374/501/69", "507/134/374/501/81", "507/134/374/501/95", "507/134/374/501/106", "507/134/374/501/117", "507/134/374/501/131", "507/134/374/501/153", "507/134/374/501/164", "507/134/374/501/177", "507/134/374/501/189", "507/134/374/501/202", "507/134/374/501/217", "507/134/374/501/230"], []⟩, none, .remainder⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/271/495/433/392"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/404"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/419"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/433"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/447"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/43"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/374/495/0"), (some "508/134/213/466/271/485/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/374/495/392"), (some "508/134/213/466/271/485/481"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/374/495/447"), (some "508/134/213/466/271/485/482"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/374/495/130"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/374/495/271"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/374/495/374"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/374/495/404"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/374/495/419"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/374/495/433"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/0"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/130"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/271"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/374"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/392"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/404"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/419"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/433"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/447"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/392/495/1"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/17"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/30"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/43"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/54"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/69"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/81"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/95"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/106"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/117"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/131"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/153"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/392/495/164"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/177"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/189"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/202"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/217"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/230"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/242"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/256"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/272"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/287"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/299"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/392/495/310"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/392/495/321"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/392/501/95"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/106"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/117"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/131"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/153"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/164"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/177"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/189"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/202"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/217"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/230"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/501/242"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/256"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/272"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/287"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/299"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/310"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/321"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/332"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/343"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/354"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/365"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/372"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/501/375"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/378"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/380"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/384"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/386"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/388"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/389"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/390"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/391"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/393"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/394"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/395"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/501/396"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/397"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/398"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/399"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/400"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/401"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/403"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/405"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/406"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/407"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/409"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/410/0"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
