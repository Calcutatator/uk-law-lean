import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"357/141/175/319/138/68/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/186"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"363/152/201/319/138/318", ⟨2021, 3, 31, by decide +kernel⟩, ⟨["356/141/68/350/0"], []⟩, (some [.wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"363/150/64/319/138", ⟨2019, 11, 22, by decide +kernel⟩, ⟨["356/141/68/350/138"], []⟩, (some [.wales]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/55"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/68"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/82"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/96"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/112"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/125"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/139"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/160"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/168"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/173"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/177"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/181"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/183"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/186"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/190"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/198"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/205"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/210"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/213"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/216"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/219"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/222"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/225"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/227"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/228"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/230"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/232"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/234"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/236"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/238"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/240"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/243"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/244"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/245"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/248"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/249"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/251"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/252"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/253"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/254"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/255"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/256"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/259"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/260"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/261"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/263"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/265"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/266"), (some "357/141/175/319/138/68/324/330"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/267"), (some "357/141/175/319/138/68/324/331"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/269"), (some "357/141/175/319/138/68/324/331"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/270"), (some "357/141/175/319/138/68/324/331"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/288"), (some "357/141/175/319/138/68/324/332"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/290"), (some "357/141/175/319/138/68/324/332"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/291"), (some "357/141/175/319/138/68/324/332"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/294"), (some "357/141/175/319/138/68/324/332"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/295"), (some "357/141/175/319/138/68/324/332"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/271/231"), (some "357/141/175/319/138/68/324/358"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/272"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/274"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/275"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/276"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/279"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/281"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/282"), (some "357/141/175/319/138/68/324/359"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/286"), (some "357/141/175/319/138/68/324/360"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/287"), (some "357/141/175/319/138/68/324/361"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/296"), (some "357/141/175/319/138/68/324/364"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/297"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/299"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/300"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/301"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/302"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/304"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/305"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/307"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/308"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/309"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/310"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/311"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/312"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/313"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/314"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/316"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/317"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/2"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/3"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/4"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/5"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/6"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/7"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/8"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/11"), (some "357/141/175/319/138/68/324/365"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/186"), (some "357/141/175/319/138/68/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/0"), (some "363/152/201/319/138/318"), (some ⟨2021, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨none, none, (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/138"), (some "363/150/64/319/138"), (some ⟨2019, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
