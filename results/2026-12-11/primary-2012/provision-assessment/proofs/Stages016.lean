import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2016, 1, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2016, 1, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2016, 1, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2016, 1, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), (some "435/145/130/396/278"), (some ⟨2015, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), (some "435/145/130/396/278"), (some ⟨2015, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), (some "435/145/130/396/278"), (some ⟨2015, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), (some "435/145/130/396/278"), (some ⟨2015, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), (some "435/145/130/396/278"), (some ⟨2015, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), (some "435/145/75/396/278"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), (some "435/145/75/396/278"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), (some "435/145/75/396/278"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/301"), (some "435/145/75/396/278"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), (some "435/145/75/396/278"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), (some "435/145/343/396/278"), (some ⟨2015, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), (some "435/145/343/396/278"), (some ⟨2015, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), (some "435/145/343/396/278"), (some ⟨2015, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), (some "435/145/343/396/278"), (some ⟨2015, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), (some "435/145/343/396/278"), (some ⟨2015, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), (some "435/145/3/396/278"), (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), (some "435/145/3/396/278"), (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), (some "435/145/3/396/278"), (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), (some "435/145/3/396/278"), (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), (some "435/145/3/396/278"), (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/0"), (some "435/145/290/396/278"), (some ⟨2015, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), (some "435/145/290/396/278"), (some ⟨2015, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), (some "435/145/290/396/278"), (some ⟨2015, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), (some "435/145/290/396/278"), (some ⟨2015, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), (some "435/145/290/396/278"), (some ⟨2015, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), (some "435/144/284/396/278"), (some ⟨2014, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), (some "435/144/284/396/278"), (some ⟨2014, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), (some "435/144/284/396/278"), (some ⟨2014, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), (some "435/144/284/396/278"), (some ⟨2014, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), (some "435/144/284/396/278"), (some ⟨2014, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2014, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2014, 6, 23, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2014, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2013, 10, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/0"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/278"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/301"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/321"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/138/393"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/229/354"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/229/367"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/241/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/241/321"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/241/380"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/253"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/264"), (some "435/143/390/396/278/0/393"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/279"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), (some "435/149/298/396/278"), (some ⟨2019, 5, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), (some "435/143/390/396/278/0/398"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/321/428/285"), (some "435/143/296/396/278/398"), (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), (some "435/143/296/396/321/0"), (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/285"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), (some "435/143/296/396/337/278"), (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), (some "435/143/296/396/337/301/403/408"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/285"), (some "435/143/296/396/337/301/403/409"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/287"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/154/21/396/138"), (some ⟨2025, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2016, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2016, 1, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/145/130/396/301"), (some ⟨2015, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/145/75/396/301"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/145/343/396/301"), (some ⟨2015, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/145/3/396/301"), (some ⟨2015, 2, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .targetUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
