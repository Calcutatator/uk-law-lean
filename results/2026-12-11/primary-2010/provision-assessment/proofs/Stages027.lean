import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"363/143/54/319/138/318", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/30"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"363/143/54/319/138/321", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/43"], []⟩, (some [.wales]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"363/143/54/319/138/322", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/55"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"363/143/54/319/138/323", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/68"], []⟩, (some [.wales]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"363/143/54/319/138/324", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/82"], []⟩, (some [.wales]), .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"363/143/54/319/138/325", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/96"], []⟩, (some [.wales]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"363/143/54/319/138/326", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/112"], []⟩, (some [.wales]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"363/143/54/319/138/327", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/125"], []⟩, (some [.wales]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"363/143/54/319/138/328", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/139"], []⟩, (some [.wales]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"363/143/54/319/138/333", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/160"], []⟩, (some [.wales]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"363/143/54/319/138/334", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/168"], []⟩, (some [.wales]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"363/143/54/319/138/335", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/173"], []⟩, (some [.wales]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"363/143/54/319/138/336", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/177"], []⟩, (some [.wales]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"363/143/54/319/138/338", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/181"], []⟩, (some [.wales]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"363/143/54/319/138/341", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/183"], []⟩, (some [.wales]), .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"363/143/54/319/138/342", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/186"], []⟩, (some [.wales]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"363/143/54/319/138/345", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/190"], []⟩, (some [.wales]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"363/143/54/319/138/346", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/198"], []⟩, (some [.wales]), .remainder⟩]
private def authorities19 : List StartAuthority := [⟨"363/143/54/319/138/348", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/205"], []⟩, (some [.wales]), .whole⟩]
private def authorities20 : List StartAuthority := [⟨"363/143/54/319/138/352", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/234"], []⟩, (some [.wales]), .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"363/143/54/319/138/353", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/236"], []⟩, (some [.wales]), .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"363/143/54/319/138/358", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/238"], []⟩, (some [.wales]), .qualified⟩]
private def authorities23 : List StartAuthority := [⟨"363/143/54/319/138/362", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/244"], []⟩, (some [.wales]), .remainder⟩]
private def authorities24 : List StartAuthority := [⟨"363/143/54/319/138/364", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["337/141/278/350/245"], []⟩, (some [.wales]), .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"363/142/209/319/231/318", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/0"], []⟩, (some [.wales]), .whole⟩]
private def authorities26 : List StartAuthority := [⟨"363/142/209/319/231/321", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/138"], []⟩, (some [.wales]), .whole⟩]
private def authorities27 : List StartAuthority := [⟨"363/143/178/319/138/318", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/204"], []⟩, (some [.wales]), .whole⟩]
private def authorities28 : List StartAuthority := [⟨"363/142/209/319/231/322", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/231"], []⟩, (some [.wales]), .whole⟩]
private def authorities29 : List StartAuthority := [⟨"363/142/209/319/231/323", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/250"], []⟩, (some [.wales]), .whole⟩]
private def authorities30 : List StartAuthority := [⟨"363/143/178/319/138/321", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/264"], []⟩, (some [.wales]), .whole⟩]
private def authorities31 : List StartAuthority := [⟨"363/143/178/319/138/322", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/278"], []⟩, (some [.wales]), .remainder⟩]
private def authorities32 : List StartAuthority := [⟨"363/143/178/319/138/323", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/293"], []⟩, (some [.wales]), .whole⟩]
private def authorities33 : List StartAuthority := [⟨"363/143/178/319/138/324", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/306"], []⟩, (some [.wales]), .whole⟩]
private def authorities34 : List StartAuthority := [⟨"363/143/178/319/138/325", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/1"], []⟩, (some [.wales]), .whole⟩]
private def authorities35 : List StartAuthority := [⟨"363/142/209/319/231/324", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/14"], []⟩, (some [.wales]), .whole⟩]
private def authorities36 : List StartAuthority := [⟨"363/143/178/319/138/326", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/96"], []⟩, (some [.wales]), .remainder⟩]
private def authorities37 : List StartAuthority := [⟨"363/143/178/319/138/327", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/112"], []⟩, (some [.wales]), .remainder⟩]
private def authorities38 : List StartAuthority := [⟨"363/142/209/319/138/318", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/210"], []⟩, (some [.wales]), .qualified⟩]
private def authorities39 : List StartAuthority := [⟨"363/142/209/319/204/318", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/210"], []⟩, (some [.wales]), .remainder⟩]
private def authorities40 : List StartAuthority := [⟨"363/142/209/319/138/321", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/213"], []⟩, (some [.wales]), .remainder⟩]
private def authorities41 : List StartAuthority := [⟨"363/142/209/319/204/321", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/216"], []⟩, (some [.wales]), .remainder⟩]
private def authorities42 : List StartAuthority := [⟨"363/142/209/319/138/322", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/219"], []⟩, (some [.wales]), .qualified⟩]
private def authorities43 : List StartAuthority := [⟨"363/142/209/319/204/322", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/219"], []⟩, (some [.wales]), .remainder⟩]
private def authorities44 : List StartAuthority := [⟨"363/142/209/319/138/323", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/222"], []⟩, (some [.wales]), .whole⟩]
private def authorities45 : List StartAuthority := [⟨"363/142/209/319/204/323", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/225"], []⟩, (some [.wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/96"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/112"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/125"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/139"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/160"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/168"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/173"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/177"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/181"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/183"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/186"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/190"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/198"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/205"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/210"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/213"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/216"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/219"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/222"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/225"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/227"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/228"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/230"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/232"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/234"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/236"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/238"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/240"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/243"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/244"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/245"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/248"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/249"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/251"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/252"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/253"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/254/138"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/254/204"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/254/231"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/255"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/256"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/259"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/349/0/343/0"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/138"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/204"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/231"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/250"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/264"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/349/0/343/278"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/293"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/349/138"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/30"), (some "363/143/54/319/138/318"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/43"), (some "363/143/54/319/138/321"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/55"), (some "363/143/54/319/138/322"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/68"), (some "363/143/54/319/138/323"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/82"), (some "363/143/54/319/138/324"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities5, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/96"), (some "363/143/54/319/138/325"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/112"), (some "363/143/54/319/138/326"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/125"), (some "363/143/54/319/138/327"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/139"), (some "363/143/54/319/138/328"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/160"), (some "363/143/54/319/138/333"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/168"), (some "363/143/54/319/138/334"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/173"), (some "363/143/54/319/138/335"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities12, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/177"), (some "363/143/54/319/138/336"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/181"), (some "363/143/54/319/138/338"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/183"), (some "363/143/54/319/138/341"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities15, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/186"), (some "363/143/54/319/138/342"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/190"), (some "363/143/54/319/138/345"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/198"), (some "363/143/54/319/138/346"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities18, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/205"), (some "363/143/54/319/138/348"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/234"), (some "363/143/54/319/138/352"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/236"), (some "363/143/54/319/138/353"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/238"), (some "363/143/54/319/138/358"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/244"), (some "363/143/54/319/138/362"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities23, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/245"), (some "363/143/54/319/138/364"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/0"), (some "363/142/209/319/231/318"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/138"), (some "363/142/209/319/231/321"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/204"), (some "363/143/178/319/138/318"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities27, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/231"), (some "363/142/209/319/231/322"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities28, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/250"), (some "363/142/209/319/231/323"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/264"), (some "363/143/178/319/138/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities30, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/278"), (some "363/143/178/319/138/322"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities31, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/293"), (some "363/143/178/319/138/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/306"), (some "363/143/178/319/138/324"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities33, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/1"), (some "363/143/178/319/138/325"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities34, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/14"), (some "363/142/209/319/231/324"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/96"), (some "363/143/178/319/138/326"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities36, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/112"), (some "363/143/178/319/138/327"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities37, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/210"), (some "363/142/209/319/138/318"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities38, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/210"), (some "363/142/209/319/204/318"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/213"), (some "363/142/209/319/138/321"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities40, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/216"), (some "363/142/209/319/204/321"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities41, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/219"), (some "363/142/209/319/138/322"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities42, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/219"), (some "363/142/209/319/204/322"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities43, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/222"), (some "363/142/209/319/138/323"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities44, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/225"), (some "363/142/209/319/204/323"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities45, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
