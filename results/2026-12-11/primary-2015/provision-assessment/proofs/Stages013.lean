import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/0/304/298/147"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/172"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/197"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/212"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/223"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/240"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/256"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/0/304/298/1"), (some "306/114/270/275/112"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/172/305/0"), (some "306/114/135/275/112"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/172/305/112"), (some "306/114/135/275/112"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/172/305/147"), (some "306/114/135/275/112"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/172/305/172"), (some "306/114/135/275/112"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/197/305/0"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/112"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/147/0"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/147/112"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/147/147"), (some "306/114/182/275/112/0"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/114/182/275/112/0", ⟨2016, 2, 1, by decide +kernel⟩, ⟨["276/114/197/305/147/147", "276/114/197/305/147/172", "276/114/197/305/172", "276/114/197/305/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "276/114/197/305/147/172"), (some "306/114/182/275/112/0"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/114/182/275/112/0", ⟨2016, 2, 1, by decide +kernel⟩, ⟨["276/114/197/305/147/147", "276/114/197/305/147/172", "276/114/197/305/172", "276/114/197/305/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "276/114/197/305/172"), (some "306/114/182/275/112/0"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/114/182/275/112/0", ⟨2016, 2, 1, by decide +kernel⟩, ⟨["276/114/197/305/147/147", "276/114/197/305/147/172", "276/114/197/305/172", "276/114/197/305/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "276/114/197/305/197"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/212"), (some "306/114/182/275/112/0"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"306/114/182/275/112/0", ⟨2016, 2, 1, by decide +kernel⟩, ⟨["276/114/197/305/147/147", "276/114/197/305/147/172", "276/114/197/305/172", "276/114/197/305/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "276/114/197/305/223"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/240"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/256"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/197/305/1"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/15"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/26"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/197/305/38"), (some "306/114/182/275/112/112"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/215"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/216"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/217"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/218"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/219"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/220"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/221"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/222"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/224"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/225"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/228"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/229"), (some "306/119/186/275/112"), (some ⟨2021, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/231"), (some "306/117/51/275/112/273"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/233"), (some "306/117/51/275/112/277"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/5"), (some "306/117/51/275/112/278"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/9"), (some "306/117/51/275/112/279"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/12"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/13"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/14"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/16"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/17"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/18"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/19"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/20"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/21"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/22"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/23"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/24"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/25"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/27"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/28"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/30"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/31"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/32"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/33"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/34"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/35"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/36"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/37"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/39"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/40"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/41"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "276/114/212/305/44/172"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/44/197"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/44/212"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "276/114/212/305/46/172"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/46/197"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/46/212"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/0"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/112"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/212"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/147"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/172"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/47/197"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/212/305/48"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/49"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/50"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/60/0"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/60/112"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/172/298/0"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/172/298/112"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/172/298/147"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/172/298/172"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/172/298/197/273"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/304/197"), none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/212/305/44/172"), none, (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
