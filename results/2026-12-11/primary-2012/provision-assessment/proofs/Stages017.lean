import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/142/35/396/138/278/393", ⟨2012, 6, 10, by decide +kernel⟩, ⟨["434/142/321/428/309/321"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/221/396/138/0", ⟨2012, 10, 8, by decide +kernel⟩, ⟨["434/142/321/428/311"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/221/396/138/138/398", ⟨2012, 10, 22, by decide +kernel⟩, ⟨["434/142/321/428/314/278"], []⟩, none, .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/221/396/138/138/400", ⟨2012, 10, 22, by decide +kernel⟩, ⟨["434/142/321/428/314/301"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/221/396/138/138/403", ⟨2012, 10, 22, by decide +kernel⟩, ⟨["434/142/321/428/319"], []⟩, none, .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/376/396/138/138/393", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["434/142/321/428/324"], []⟩, none, .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"435/142/376/396/138/138/398", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["434/142/321/428/326"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/142/376/396/138/138/400", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["434/142/321/428/327"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/142/221/396/138/278", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/321/428/329"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/142/221/396/138/301", ⟨2012, 11, 26, by decide +kernel⟩, ⟨["434/142/321/428/331"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"435/142/221/396/138/337/393", ⟨2012, 12, 5, by decide +kernel⟩, ⟨["434/142/321/428/344"], []⟩, none, .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"435/142/221/396/138/337/398", ⟨2012, 12, 5, by decide +kernel⟩, ⟨["434/142/321/428/345"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"435/143/222/396/138", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/321/428/347"], []⟩, none, .remainder⟩]
private def authorities14 : List StartAuthority := [⟨"435/142/221/396/138/337/400", ⟨2012, 12, 5, by decide +kernel⟩, ⟨["434/142/321/428/349"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"435/142/221/396/138/337/403", ⟨2012, 12, 5, by decide +kernel⟩, ⟨["434/142/321/428/351"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"435/142/283/396/138/138/393", ⟨2013, 8, 1, by decide +kernel⟩, ⟨["434/142/321/428/355/138"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "435/145/290/396/301"), (some ⟨2015, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/144/284/396/301"), (some ⟨2014, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/144/193/396/301"), (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/321/428/290/0/403"), (some "435/154/21/396/337"), (some ⟨2025, 11, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/290/0/404"), (some "435/143/296/396/367/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/290/0/405"), (some "435/149/93/396/138"), (some ⟨2019, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/290/278"), (some "435/143/296/396/367/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/295"), (some "435/143/390/396/278/0/400"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/295"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/297"), (some "435/149/19/396/138"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/297"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/0"), (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/138"), (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/367"), (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/380"), (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/321"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/298/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/298/354"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/299"), (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/321/428/300/278/393"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/302"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/305"), (some "435/144/193/396/337"), (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/306"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/308"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/309/0"), (some "435/143/390/396/354/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/309/138"), (some "435/143/390/396/354/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/309/321"), (some "435/142/35/396/138/278/393"), (some ⟨2012, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 6, 10, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/311"), (some "435/142/221/396/138/0"), (some ⟨2012, 10, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/314/0"), (some "435/147/348/396/70"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/0"), (some "435/142/221/396/138/138/393"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/0"), (some "435/142/35/396/138/278/398"), (some ⟨2012, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/138"), (some "435/142/35/396/138/278/400/408"), (some ⟨2012, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/278"), (some "435/142/221/396/138/138/398"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/321/428/314/278"), (some "435/142/35/396/138/278/400/409"), (some ⟨2012, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/301"), (some "435/142/221/396/138/138/400"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 10, 22, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/315"), (some "435/142/376/396/138/0/393"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/319"), (some "435/142/221/396/138/138/403"), (some ⟨2012, 10, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/428/320/0"), (some "435/143/390/396/354/0/398"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/320/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/320/138"), (some "435/143/390/396/354/0/398"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/320/301"), (some "435/143/390/396/354/0/398"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/320/321"), (some "435/143/390/396/354/0/398"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/320/278"), (some "435/143/390/396/354/0/398"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/320/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/320/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/324"), (some "435/142/376/396/138/0/398"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/324"), (some "435/142/376/396/138/138/393"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/321/428/326"), (some "435/142/376/396/138/138/398"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/327"), (some "435/142/376/396/138/138/400"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/328/0"), (some "435/143/390/396/354/0/400"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/328/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/328/138"), (some "435/143/390/396/354/0/400"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/328/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/329"), (some "435/142/221/396/138/278"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 12, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/331"), (some "435/142/221/396/138/301"), (some ⟨2012, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/332/0"), (some "435/143/390/396/354/0/403"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/332/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/321/428/332/138"), (some "435/143/390/396/354/0/403"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/332/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/332/301"), (some "435/143/390/396/354/0/403"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/332/321"), (some "435/143/390/396/354/0/403"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/332/380"), (some "435/143/390/396/354/0/403"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/332/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/333/0"), (some "435/142/376/396/138/0/400"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/333/138"), (some "435/142/376/396/138/0/400"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/344"), (some "435/142/221/396/138/321/393"), (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/344"), (some "435/142/221/396/138/337/393"), (some ⟨2012, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities11, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/321/428/345"), (some "435/142/221/396/138/337/398"), (some ⟨2012, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/347"), (some "435/143/222/396/138"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/321/428/347"), (some "435/142/221/396/138/321/398"), (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/349"), (some "435/142/221/396/138/337/400"), (some ⟨2012, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/351"), (some "435/142/221/396/138/337/403"), (some ⟨2012, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2012, 12, 5, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/353"), (some "435/142/271/396/138/0"), (some ⟨2012, 11, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/353"), (some "435/142/271/396/138/0"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/142/283/396/138/0/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/355/138"), (some "435/142/283/396/138/138/393"), (some ⟨2013, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/358"), (some "435/142/283/396/138/0/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/0"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/138"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/278"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/0"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/138"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/278"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/363/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/0"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/138"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/321"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
