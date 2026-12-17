import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/143/252/396/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/56/427/299"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/299/422/108"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/123"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/139"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/164"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/177"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/189"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/201"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/214"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/229"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/241"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/253"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/264"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/299/422/279"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/285"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/287"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/290"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/293"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/295"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/297"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/298"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/299"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/300"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/302"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/305"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/299/422/306"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/308"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/309"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/311"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/314"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/315"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/319"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/320"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/322"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/324"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/326"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/327"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/299/422/328"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/329"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/331"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/332"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/333"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/428/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/337"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/354"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/367"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/380"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/1"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/13"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/28"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/44"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/56"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/70"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/83"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/96"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/108"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/123"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/139"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/164"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/177"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/189"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/201"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/214"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/229"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/241"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/253"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/264"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/279"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/285"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/287"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/290"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/293"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/295"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/297"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/298"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/299"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/300"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/302"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/305"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/306"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/308"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/309"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/311"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/314"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/315"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/319"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/320"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/322"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/324"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/326"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/327"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/328"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/329"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
