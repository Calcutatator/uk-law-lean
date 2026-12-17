import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/135/15/466/271/0", ⟨2012, 4, 23, by decide +kernel⟩, ⟨["507/134/392/500/30/495/365", "507/134/392/500/30/495/372", "507/134/392/500/30/495/375", "507/134/392/500/30/495/378", "507/134/392/500/30/495/66"], ["507/134/392/500/30/495/372/130"]⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/134/216/466/130", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/404"], []⟩, none, .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/259/466/130", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/419/501/0", "507/134/419/501/130", "507/134/419/501/271"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/138/47/466/271", ⟨2015, 4, 14, by decide +kernel⟩, ⟨["507/134/433"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"508/134/197/466/130", ⟨2011, 10, 13, by decide +kernel⟩, ⟨["507/134/17/501/380"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/134/175/466/130", ⟨2011, 9, 15, by decide +kernel⟩, ⟨["507/134/17/501/382"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"508/134/127/466/130", ⟨2011, 8, 19, by decide +kernel⟩, ⟨["507/134/30/496/0", "507/134/30/501/0", "507/134/30/501/130", "507/134/30/501/271", "507/134/30/501/374", "507/134/30/501/392", "507/134/30/501/404", "507/134/30/501/419", "507/134/30/501/433", "507/134/30/501/447", "507/134/30/501/1", "507/134/30/501/17", "507/134/30/501/30", "507/134/30/501/43", "507/134/30/501/54", "507/134/30/500/0"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"508/134/128/466/130", ⟨2011, 9, 19, by decide +kernel⟩, ⟨["507/134/30"], []⟩, none, .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"508/135/254/466/130/464", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/501/0", "507/134/43/501/130", "507/134/43/501/271", "507/134/43/501/374", "507/134/43/501/392", "507/134/43/501/404", "507/134/43/501/419", "507/134/43/501/433", "507/134/43/501/447", "507/134/43/501/1", "507/134/43/501/17", "507/134/43/501/30", "507/134/43/501/43", "507/134/43/501/54", "507/134/43/501/69", "507/134/43/501/81", "507/134/43/501/95", "507/134/43/501/106", "507/134/43/501/117", "507/134/43/501/131", "507/134/43/501/153", "507/134/43/501/164", "507/134/43/501/177", "507/134/43/501/189", "507/134/43/501/202", "507/134/43/501/217", "507/134/43/501/230", "507/134/43/501/242", "507/134/43/501/256", "507/134/43/501/272", "507/134/43/501/287", "507/134/43/501/299", "507/134/43/501/310", "507/134/43/501/321", "507/134/43/501/332", "507/134/43/501/343", "507/134/43/501/354", "507/134/43/501/365", "507/134/43/501/372", "507/134/43/501/375", "507/134/43/501/378", "507/134/43/501/380", "507/134/43/501/382", "507/134/43/501/384", "507/134/43/501/386", "507/134/43/501/388", "507/134/43/501/389", "507/134/43/501/390", "507/134/43/501/391", "507/134/43/501/393", "507/134/43/501/394", "507/134/43/501/395", "507/134/43/501/396", "507/134/43/501/397", "507/134/43/501/398", "507/134/43/501/399", "507/134/43/501/400", "507/134/43/501/403", "507/134/43/501/405", "507/134/43/501/406", "507/134/43/501/407", "507/134/43/501/409", "507/134/43/501/410", "507/134/43/501/411", "507/134/43/501/412", "507/134/43/501/414", "507/134/43/501/416", "507/134/43/501/418", "507/134/43/501/420", "507/134/43/501/421", "507/134/43/501/422", "507/134/43/501/424", "507/134/43/501/425", "507/134/43/501/426", "507/134/43/501/427", "507/134/43/501/428", "507/134/43/501/429", "507/134/43/501/431", "507/134/43/501/434", "507/134/43/501/435", "507/134/43/501/436", "507/134/43/501/437", "507/134/43/501/438", "507/134/43/501/439", "507/134/43/501/440", "507/134/43/501/441", "507/134/43/501/443", "507/134/43/501/445", "507/134/43/501/448", "507/134/43/501/449", "507/134/43/501/450", "507/134/43/501/452", "507/134/43/501/453", "507/134/43/501/454", "507/134/43/501/455", "507/134/43/501/457", "507/134/43/501/458", "507/134/43/501/460", "507/134/43/501/2", "507/134/43/501/4", "507/134/43/501/5"], []⟩, none, .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/501/69"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/501/81"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/365"), (some "508/135/15/466/271/0"), (some ⟨2012, 4, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/392/500/30/495/372"), (some "508/135/15/466/271/0"), (some ⟨2012, 4, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/392/500/30/495/375"), (some "508/135/15/466/271/0"), (some ⟨2012, 4, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/392/500/30/495/378"), (some "508/135/15/466/271/0"), (some ⟨2012, 4, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/392/500/30/495/66"), (some "508/135/15/466/271/0"), (some ⟨2012, 4, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/501/0"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/501/130"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/501/271"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/501/374"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/501/392"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/404/500/0/495/0"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/130"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/271"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/374"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/392"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/404"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/419"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/433"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/447"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/1"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/17"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/30"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/404/500/0/495/43"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/54"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/69"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/81"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/95"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/106"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/117"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/131"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/153"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/164"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/177"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/189"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/404/500/0/495/202"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/217"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/230"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/0/495/242"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/0"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/130"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/271"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/374"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/392"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/404"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/419"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/433"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/404/500/130/495/447"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/130/495/1"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/404/500/271"), (some "508/134/216/466/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/419/501/0"), (some "508/134/259/466/130"), (some ⟨2012, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/419/501/130"), (some "508/134/259/466/130"), (some ⟨2012, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/419/501/271"), (some "508/134/259/466/130"), (some ⟨2012, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/433/501/0/0"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/433/501/0/271"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/433/501/0/392"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/433/501/0/130"), (some "508/138/47/466/130"), (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/433/501/0/374"), (some "508/138/47/466/130"), (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/433/501/0/130"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/433/501/0/374"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/433/501/130"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/433/500"), (some "508/138/47/466/130"), (some ⟨2015, 2, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/433/500"), (some "508/138/47/466/271"), (some ⟨2015, 4, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/17/501/380"), (some "508/134/197/466/130"), (some ⟨2011, 10, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 10, 13, by decide +kernel⟩], 1),
  (⟨(some "507/134/17/501/382"), (some "508/134/175/466/130"), (some ⟨2011, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 9, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/17/501/443"), (some "508/134/264/466/130"), (some ⟨2011, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/30/501/0"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/130"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/271"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/374"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/392"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/30/501/404"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/419"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/433"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/447"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/1"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/17"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/30"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/43"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/54"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/81"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/501/95"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/0/496/0"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/30/500/0/496/130"), (some "508/134/127/466/130"), (some ⟨2011, 8, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/0"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/130"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/271"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/374"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/392"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/404"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/419"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/433"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/30/500/130/495/447"), (some "508/134/128/466/130"), (some ⟨2011, 9, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/0"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/130"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
