import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/142/161/396/278/406", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/380/427/380/423/301", "434/142/380/427/380/422/108", "434/142/380/427/380/422/123", "434/142/380/427/380/422/139"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/161/396/301/403", ⟨2012, 11, 1, by decide +kernel⟩, ⟨["434/142/380/427/380/422/337", "434/142/380/427/380/422/354", "434/142/380/427/380/422/367", "434/142/380/427/380/422/380", "434/142/380/427/380/422/1", "434/142/380/427/380/422/13", "434/142/380/427/380/422/28", "434/142/380/427/380/422/44", "434/142/380/427/380/422/56", "434/142/380/427/380/422/83", "434/142/380/427/380/422/96"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/161/396/301/404", ⟨2012, 11, 1, by decide +kernel⟩, ⟨["434/142/380/427/380/422/70"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/161/396/321/403", ⟨2012, 11, 25, by decide +kernel⟩, ⟨["434/142/380/427/380/423/13", "434/142/380/427/380/422/60", "434/142/380/427/380/422/62", "434/142/380/427/380/422/64", "434/142/380/427/380/422/66", "434/142/380/427/380/422/67"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/30/396/278/394", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["434/142/380/427/380/423/138", "434/142/380/427/380/422/321"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/30/396/301/414", ⟨2012, 7, 10, by decide +kernel⟩, ⟨["434/142/380/427/380/423/321", "434/142/380/427/380/422/164", "434/142/380/427/380/422/177", "434/142/380/427/380/422/189", "434/142/380/427/380/422/201", "434/142/380/427/380/422/214", "434/142/380/427/380/422/229", "434/142/380/427/380/422/241", "434/142/380/427/380/422/253", "434/142/380/427/380/422/264", "434/142/380/427/380/422/279", "434/142/380/427/380/422/285", "434/142/380/427/380/422/287", "434/142/380/427/380/422/290", "434/142/380/427/380/422/293"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/331"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/332"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/333"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/336"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/338"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/339"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/341"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/342"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/344"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/345"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/347"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/349"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "435/142/182/396/138/394/410"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/353"), (some "435/142/182/396/138/394/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/355"), (some "435/142/182/396/138/394/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/356"), (some "435/142/182/396/138/394/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/357"), (some "435/142/182/396/138/394/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/358"), (some "435/142/182/396/138/394/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/359"), (some "435/142/182/396/138/394/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/142/182/396/138/394/412"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/361"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/362"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/363"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/365"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/366"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/368"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/369"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/370"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/371"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/372"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/373"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/375"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/377"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/378"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/379"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/381"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/382"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/383"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/384"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/385"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/386"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/387"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/388"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/389"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/391"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/2"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/3"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/4"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/6"), (some "435/142/182/396/138/394/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/7"), (some "435/142/182/396/138/394/437"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/8"), (some "435/142/182/396/138/394/437"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/9"), (some "435/142/182/396/138/394/437"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/10"), (some "435/142/182/396/138/394/437"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/142/182/396/138/394/438"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/14/0"), (some "435/142/182/396/138/394/439"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/14/278"), (some "435/142/182/396/138/394/439"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/16"), (some "435/142/182/396/138/394/442"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/22"), (some "435/142/182/396/138/394/442"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/23/0"), (some "435/142/182/396/138/394/443"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/23/278"), (some "435/142/182/396/138/394/443"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/24"), (some "435/142/182/396/138/394/444"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/25"), (some "435/142/182/396/138/394/445"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/42"), (some "435/142/182/396/138/394/446"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/50"), (some "435/142/182/396/278/420"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/51"), (some "435/142/182/396/278/420"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/108"), (some "435/142/161/396/278/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/123"), (some "435/142/161/396/278/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/139"), (some "435/142/161/396/278/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/337"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/354"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/367"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/380"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/1"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/13"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/28"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/44"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/56"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/83"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/96"), (some "435/142/161/396/301/403"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/70"), (some "435/142/161/396/301/404"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/60"), (some "435/142/161/396/321/403"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/62"), (some "435/142/161/396/321/403"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/64"), (some "435/142/161/396/321/403"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/66"), (some "435/142/161/396/321/403"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/67"), (some "435/142/161/396/321/403"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/321"), (some "435/142/30/396/278/394"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/164"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/177"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/189"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/201"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/214"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/229"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/241"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/253"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/264"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/279"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
