import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/294/370/250"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/251"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/254"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/256"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/258"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/259"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/164"), (some "383/149/333/347/265/351"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/333/347/265/351", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/294/370/164", "382/148/223/376/98/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/27"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/29"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/30"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/31"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/32"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/34"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/35"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/36"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/37"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/38"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/39"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/41"), (some "383/150/315/347/143/345"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/345", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/376/27", "382/148/233/376/29", "382/148/233/376/30", "382/148/233/376/31", "382/148/233/376/32", "382/148/233/376/34", "382/148/233/376/35", "382/148/233/376/36", "382/148/233/376/37", "382/148/233/376/38", "382/148/233/376/39", "382/148/233/376/41"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/70"), (some "383/150/282/347/143"), (some ⟨2015, 3, 11, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/282/347/143", ⟨2015, 3, 11, by decide +kernel⟩, ⟨["382/148/233/376/70"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/40/370/0"), (some "383/150/315/347/143/349"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/349", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/375/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/40/370/143"), (some "383/150/315/347/143/349"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/349", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/375/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/375/40/370/222"), (some "383/150/315/347/143/349"), (some ⟨2015, 4, 30, by decide +kernel⟩), none, .whole⟩, [⟨"383/150/315/347/143/349", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["382/148/233/375/40"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/233/376/289"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/292"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/293"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/295/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/295/143"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/295/222"), (some "383/149/201/347/143/345"), (some ⟨2014, 2, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/143/345", ⟨2014, 2, 18, by decide +kernel⟩, ⟨["382/148/233/376/295/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 2, 18, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/297"), (some "383/149/201/347/222/345"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/345", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/297"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/298"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/299"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/300"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/301"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/302"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/303"), (some "383/149/201/347/222/349"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/349", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/303"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/306"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/308"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/311"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/312"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/316"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/318"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/321"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/323"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/324"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/325"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/326"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/327"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/330/0"), (some "383/149/201/347/222/350"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/350", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/330/0", "382/148/233/376/330/143", "382/148/233/376/330/222", "382/148/233/376/330/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/330/143"), (some "383/149/201/347/222/350"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/350", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/330/0", "382/148/233/376/330/143", "382/148/233/376/330/222", "382/148/233/376/330/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/330/222"), (some "383/149/201/347/222/350"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/350", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/330/0", "382/148/233/376/330/143", "382/148/233/376/330/222", "382/148/233/376/330/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/330/249"), (some "383/149/201/347/222/350"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/350", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/330/0", "382/148/233/376/330/143", "382/148/233/376/330/222", "382/148/233/376/330/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/330/265"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/331"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/332"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/333/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/333/279"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/333/143"), (some "383/149/201/347/222/351"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/351", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/333/143", "382/148/233/376/333/222", "382/148/233/376/333/249", "382/148/233/376/333/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/333/222"), (some "383/149/201/347/222/351"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/351", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/333/143", "382/148/233/376/333/222", "382/148/233/376/333/249", "382/148/233/376/333/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/333/249"), (some "383/149/201/347/222/351"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/351", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/333/143", "382/148/233/376/333/222", "382/148/233/376/333/249", "382/148/233/376/333/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/333/265"), (some "383/149/201/347/222/351"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/351", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/333/143", "382/148/233/376/333/222", "382/148/233/376/333/249", "382/148/233/376/333/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/334"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/335"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/337"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/341"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/342"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/343"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/2"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/4"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/6"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/7"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/8"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/10"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/11"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/12"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/13"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/14"), (some "383/149/201/347/222/352"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/352", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/14", "382/148/233/376/16"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/16"), (some "383/149/201/347/222/352"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/222/352", ⟨2014, 3, 10, by decide +kernel⟩, ⟨["382/148/233/376/14", "382/148/233/376/16"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/376/17"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/18"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/21/143"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/21/222"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/21/249"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/21/265"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/376/23/0"), (some "383/149/201/347/222/353"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/23/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/23/222"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/23/249"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/24"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/376/64"), (some "383/149/201/347/143/349"), (some ⟨2014, 2, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/201/347/143/349", ⟨2014, 2, 18, by decide +kernel⟩, ⟨["382/148/233/376/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 2, 18, by decide +kernel⟩], 1),
  (⟨(some "382/148/233/375/279/370/0"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/143"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/222"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/249"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/265"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/279/370/279"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
