import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/141/175/319/138/250/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/230", "356/141/68/350/232", "356/141/68/350/234", "356/141/68/350/236", "356/141/68/350/238", "356/141/68/350/240", "356/141/68/350/243", "356/141/68/350/244", "356/141/68/350/245", "356/141/68/350/248", "356/141/68/350/249", "356/141/68/350/251", "356/141/68/350/252", "356/141/68/350/253", "356/141/68/350/254", "356/141/68/350/255", "356/141/68/350/256", "356/141/68/350/259", "356/141/68/350/260", "356/141/68/350/261", "356/141/68/350/263", "356/141/68/350/265"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"357/141/175/319/138/250/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/266"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/175/319/138/250/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/267", "356/141/68/350/269", "356/141/68/350/270", "356/141/68/350/271", "356/141/68/350/272", "356/141/68/350/274", "356/141/68/350/275", "356/141/68/350/276", "356/141/68/350/279", "356/141/68/350/281", "356/141/68/350/282", "356/141/68/350/283", "356/141/68/350/285", "356/141/68/350/286", "356/141/68/350/287", "356/141/68/350/288"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/175/319/138/250/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/291"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/175/319/138/250/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/294", "356/141/68/350/295", "356/141/68/350/297"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩,
  ⟨"357/141/175/319/138/250/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/296"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/175/319/138/264/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/299", "356/141/68/350/300", "356/141/68/350/301", "356/141/68/350/302", "356/141/68/350/304", "356/141/68/350/305", "356/141/68/350/307", "356/141/68/350/308", "356/141/68/350/309", "356/141/68/350/310"], ["356/141/68/350/302/0", "356/141/68/350/302/138"]⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/175/319/138/264/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/311"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/175/319/138/264/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/312"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/175/319/138/264/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/313", "356/141/68/350/314"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/175/319/138/264/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/316"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/175/319/138/264/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/317"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/175/319/138/278/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/2", "356/141/68/350/3", "356/141/68/350/4", "356/141/68/350/5", "356/141/68/350/6", "356/141/68/350/7"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩,
  ⟨"357/141/175/319/138/278/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/7/204", "356/141/68/350/7/231"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"357/141/175/319/138/278/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/11"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"357/141/175/319/138/293", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/12", "356/141/68/350/13", "356/141/68/350/15", "356/141/68/350/17", "356/141/68/350/18"], ["356/141/68/350/12/231"]⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/141/175/319/138/306/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/19", "356/141/68/350/20", "356/141/68/350/22"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/141/175/319/138/306/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/23/0/318", "356/141/68/350/23/0/321", "356/141/68/350/23/138"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities16 : List StartAuthority := [⟨"357/141/175/319/138/306/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/23/0/322"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities17 : List StartAuthority := []
private def authorities18 : List StartAuthority := [⟨"357/141/175/319/138/306/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/23/204"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"357/141/175/319/138/306/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/25"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/248"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/249"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/251"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/252"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/253"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/254"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/255"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/256"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/259"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/260"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/261"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/263"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/265"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/0"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/138"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/204"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/231"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/250"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/264"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/278"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/293"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/266/306"), (some "357/141/175/319/138/250/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/267"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/269"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/270"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/271"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/272"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/274"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/275"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/276"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/279"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/281"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/282"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/283"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/285"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/286"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/287"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/288"), (some "357/141/175/319/138/250/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/291"), (some "357/141/175/319/138/250/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/294"), (some "357/141/175/319/138/250/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/295"), (some "357/141/175/319/138/250/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/296"), (some "357/141/175/319/138/250/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/297"), (some "357/141/175/319/138/250/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/299"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/300"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/301"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/302"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/304"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/305"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/307"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/308"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/309"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/310"), (some "357/141/175/319/138/264/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/0"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/138"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/204"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/231"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/250"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/264"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/278"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/311/293"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/306"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/1"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/14"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/311/30"), (some "357/141/175/319/138/264/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/312"), (some "357/141/175/319/138/264/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨none, (some "357/141/175/319/138/264/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .targetUnresolved, [], 2),
  (⟨(some "356/141/68/350/314"), (some "357/141/175/319/138/264/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/316"), (some "357/141/175/319/138/264/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/317"), (some "357/141/175/319/138/264/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/2"), (some "357/141/175/319/138/278/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/3"), (some "357/141/175/319/138/278/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/4"), (some "357/141/175/319/138/278/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/5"), (some "357/141/175/319/138/278/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/6"), (some "357/141/175/319/138/278/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/7"), (some "357/141/175/319/138/278/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/11"), (some "357/141/175/319/138/278/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/12"), (some "357/141/175/319/138/293"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/13"), (some "357/141/175/319/138/293"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/15"), (some "357/141/175/319/138/293"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/17"), (some "357/141/175/319/138/293"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/18"), (some "357/141/175/319/138/293"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/19"), (some "357/141/175/319/138/306/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/20"), (some "357/141/175/319/138/306/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/22"), (some "357/141/175/319/138/306/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨none, (some "357/141/175/319/138/306/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities15, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/23/0/322"), (some "357/141/175/319/138/306/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨none, none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities17, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/23/204"), (some "357/141/175/319/138/306/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/0"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/138"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/204"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/231"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/250"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/264"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/25/278"), (some "357/141/175/319/138/306/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
