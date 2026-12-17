import UKLaw.Legislation.NorthernIrelandBudget2011

open Std.Time UKLaw.Legislation.NorthernIrelandBudget2011
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 1000000

example : assent .march = ⟨2011, 3, 22, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .march) .commencement .statutoryDefault = .dated .commencement ⟨2011, 3, 22, by decide +kernel⟩ := by decide +kernel
example : assent .july = ⟨2011, 7, 25, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .july) .commencement .statutoryDefault = .dated .commencement ⟨2011, 7, 25, by decide +kernel⟩ := by decide +kernel
example : assent .revision = ⟨2012, 3, 20, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .revision) .commencement .statutoryDefault = .dated .commencement ⟨2012, 3, 20, by decide +kernel⟩ := by decide +kernel
example : assent .repeal = ⟨2014, 7, 16, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .repeal) .commencement .statutoryDefault = .dated .commencement ⟨2014, 7, 16, by decide +kernel⟩ := by decide +kernel
example : status .first ((assent .march).addDays (-1)) = .beforeAssent ∧ status .first (assent .march) = .commenced := by decide +kernel
example : status .first ((assent .repeal).addDays (-1)) = .commenced ∧ status .first ⟨2014, 7, 16, by decide +kernel⟩ = .repealed := by decide +kernel
example : status .second ((assent .july).addDays (-1)) = .beforeAssent ∧ status .second (assent .july) = .commenced := by decide +kernel
example : status .second ((assent .repeal).addDays (-1)) = .commenced ∧ status .second ⟨2014, 7, 16, by decide +kernel⟩ = .repealed := by decide +kernel
example : figures = [
  ⟨.march, 1, 2011, .supply, 1534541700000⟩,
  ⟨.march, 2, 2011, .resources, 1623323600000⟩,
  ⟨.march, 3, 2011, .accruing, 235622600000⟩,
  ⟨.march, 4, 2012, .supply, 665466300000⟩,
  ⟨.march, 5, 2012, .borrowing, 332733100000⟩,
  ⟨.march, 6, 2012, .resources, 733643200000⟩,
  ⟨.july, 1, 2012, .supply, 814169500000⟩,
  ⟨.july, 2, 2012, .borrowing, 407084700000⟩,
  ⟨.july, 3, 2012, .resources, 865646800000⟩,
  ⟨.july, 4, 2012, .accruing, 211627200000⟩,
  ⟨.july, 5, 2010, .supply, 2327878113⟩,
  ⟨.july, 6, 2010, .resources, 1783699470⟩,
  ⟨.revision, 1, 2012, .supply, 1524404000000⟩,
  ⟨.revision, 2, 2012, .resources, 1622094400000⟩,
  ⟨.revision, 3, 2012, .accruing, 222132100000⟩] := by decide +kernel
-- nia/2011/14/1/2 in pence
example : ([27877500000, 15658800000, 201998800000, 12880200000, 104259300000, 27037200000, 25463600000, 10500000000, 459020100000, 0, 15616300000, 157720000000, 85385800000, 371955100000, 9155100000, 4569700000, 170300000, 944100000, 833900000, 157000000, 3338900000] : List Int).sum = 1534541700000 := by decide +kernel
example : ([3171000000, -1196700000, 5030600000, -2451700000, 4071200000, -68500000, 721500000, -2500000000, 65775400000, 0, -16176100000, 23301800000, -4381100000, -5189000000, -48700000, -227900000, 30900000, -36800000, -73400000, -42300000, -159700000] : List Int).sum = 69550500000 := by decide +kernel
-- nia/2011/14/2/2 in pence
example : ([27327900000, 15211300000, 198404800000, 3807400000, 58295400000, 91845100000, 26105900000, 16974200000, 4916000000, 53013200000, 396494900000, 9183500000, 85016200000, 15995700000, 154203500000, 52100200000, 19708300000, 318100000000, 44780700000, 13394900000, 8389100000, 4759000000, 168900000, 897300000, 840900000, 53900000, 3335400000] : List Int).sum = 1623323600000 := by decide +kernel
example : ([2876500000, -2417500000, 4787600000, 340400000, 10875900000, 8753800000, -1618300000, 1619900000, 946500000, 9698400000, 7245800000, 664400000, 20928800000, -16891100000, 25710500000, -1292400000, -3391100000, -9559400000, -1535600000, 6360200000, -45200000, -384900000, 27700000, -60600000, -60000000, -300000, -403200000] : List Int).sum = 63176800000 := by decide +kernel
-- nia/2011/14/2/3 in pence
example : ([34725900000, 69400000, 1497900000, 0, 18438700000, 9036500000, 863100000, 4393800000, 4306400000, 40025600000, 50119800000, 0, 30080500000, 2124000000, 4730100000, 2646700000, 7132700000, 11044400000, 9783500000, 1184600000, 1847500000, 4500000, 0, 401200000, 285200000, 722500000, 158100000] : List Int).sum = 235622600000 := by decide +kernel
example : ([-15054800000, -618500000, 1497800000, 0, 858200000, 239000000, -613300000, 1833800000, 1946600000, 20726800000, -214300000, 0, -1234100000, -1648400000, 675200000, -541300000, -17300000, -2062600000, -3690700000, -12444300000, 1509900000, 3500000, 0, 37400000, 0, 11300000, 150000000] : List Int).sum = -8650100000 := by decide +kernel
-- nia/2011/14/3/2 in pence
example : ([12544900000, 7046500000, 90899500000, 5796100000, 46916700000, 12166700000, 11458600000, 4725000000, 184185000000, 0, 7027300000, 70974000000, 38423700000, 164629100000, 4119800000, 2056400000, 76600000, 424800000, 375300000, 117800000, 1502500000] : List Int).sum = 665466300000 := by decide +kernel
-- nia/2011/14/4/2 in pence
example : ([12297600000, 6845100000, 89282200000, 1713300000, 26232900000, 41330300000, 11747700000, 9850600000, 23855900000, 178422700000, 4132600000, 38257300000, 7198100000, 69391600000, 23445100000, 12000000000, 143145000000, 20151300000, 6027700000, 3775100000, 2141600000, 76000000, 403800000, 378400000, 40400000, 1500900000] : List Int).sum = 733643200000 := by decide +kernel
-- nia/2011/29/1/2 in pence
example : ([18515400000, 5342800000, 111488900000, 7567800000, 54979600000, 36099200000, 13071300000, 2275000000, 217131700000, 0, 6000700000, 66585200000, 56309000000, 208292600000, 4845700000, 2222600000, 104900000, 548600000, 483400000, 81000000, 2224100000] : List Int).sum = 814169500000 := by decide +kernel
-- nia/2011/29/2/2 in pence
example : ([13390300000, 6061900000, 108378600000, 1862900000, 25703000000, 40607900000, 19339100000, 11311300000, 33796000000, 216860700000, 3617100000, 39004800000, 7535100000, 67469500000, 33861000000, 11087600000, 191413900000, 19625100000, 4166700000, 4458700000, 2714900000, 97300000, 574700000, 475800000, 0, 2232900000] : List Int).sum = 865646800000 := by decide +kernel
-- nia/2011/29/2/3 in pence
example : ([29516500000, 287300000, 1520700000, 0, 18564100000, 8615700000, 1584300000, 8143600000, 20278100000, 51465400000, 0, 30952800000, 2910700000, 4491800000, 2171100000, 6698000000, 11058500000, 8450800000, 1472500000, 1924800000, 201000000, 0, 363800000, 208000000, 739600000, 8100000] : List Int).sum = 211627200000 := by decide +kernel
-- nia/2011/29/3/2 in pence
example : ([2327878113] : List Int).sum = 2327878113 := by decide +kernel
-- nia/2011/29/4/2 in pence
example : ([1414014257, 369685213] : List Int).sum = 1783699470 := by decide +kernel
-- nia/2012/2/1/2 in pence
example : ([32950300000, 12664200000, 208314000000, 14433900000, 107443100000, 46956100000, 23164300000, 9100000000, 424434900000, 0, 13445500000, 148426400000, 90764300000, 372935900000, 9151200000, 4391500000, 177900000, 941800000, 858700000, 106600000, 3743400000] : List Int).sum = 1524404000000 := by decide +kernel
example : ([1890000000, 274900000, 5925600000, 1070000000, 5546800000, -1309800000, -1365600000, 2100000000, 23118200000, 0, 417500000, 10867200000, -3968400000, 14200000, 185700000, 112500000, -3600000, -31600000, 0, -92200000, 16800000] : List Int).sum = 44768200000 := by decide +kernel
-- nia/2012/2/2/2 in pence
example : ([28308900000, 12970500000, 202250200000, 3705700000, 52367100000, 84662500000, 28736100000, 20290200000, 48327900000, 411525300000, 8983500000, 69936500000, 16148600000, 151617000000, 60832900000, 20613000000, 326402100000, 43681400000, 9221100000, 10454700000, 5211200000, 175900000, 863400000, 842200000, 74200000, 3892300000] : List Int).sum = 1622094400000 := by decide +kernel
example : ([2621000000, 63500000, 4589400000, 129500000, 431200000, 2724300000, -2350700000, -871700000, -9324000000, 16241900000, 1233800000, -7325600000, 1415400000, 14755900000, 3526800000, -2474600000, -8156800000, 3905000000, -973300000, 2220900000, 354700000, 2600000, -115100000, -12000000, 33800000, 158500000] : List Int).sum = 22804400000 := by decide +kernel
-- nia/2012/2/2/3 in pence
example : ([35260600000, 69600000, 1940300000, 0, 18088600000, 8673800000, 1877400000, 8615900000, 21275000000, 52516600000, 0, 34491000000, 2342400000, 5067900000, 3092000000, 6529000000, 10145700000, 7946900000, 1022500000, 1747800000, 4500000, 600000, 377900000, 208000000, 739500000, 98600000] : List Int).sum = 222132100000 := by decide +kernel
example : ([5744100000, -217700000, 419600000, 0, -475500000, 58100000, 293100000, 472300000, 996900000, 1051200000, 0, 3538200000, -568300000, 576100000, 920900000, -169000000, -912800000, -503900000, -450000000, -177000000, -196500000, 600000, 14100000, 0, -100000, 90500000] : List Int).sum = 10504900000 := by decide +kernel
-- Revised entries in department and line order for nia/2012/2/1/2
example : ([(12544900000 + 18515400000, 1890000000, 32950300000), (7046500000 + 5342800000, 274900000, 12664200000), (90899500000 + 111488900000, 5925600000, 208314000000), (5796100000 + 7567800000, 1070000000, 14433900000), (46916700000 + 54979600000, 5546800000, 107443100000), (12166700000 + 36099200000, -1309800000, 46956100000), (11458600000 + 13071300000, -1365600000, 23164300000), (4725000000 + 2275000000, 2100000000, 9100000000), (184185000000 + 217131700000, 23118200000, 424434900000), (0 + 0, 0, 0), (7027300000 + 6000700000, 417500000, 13445500000), (70974000000 + 66585200000, 10867200000, 148426400000), (38423700000 + 56309000000, -3968400000, 90764300000), (164629100000 + 208292600000, 14200000, 372935900000), (4119800000 + 4845700000, 185700000, 9151200000), (2056400000 + 2222600000, 112500000, 4391500000), (76600000 + 104900000, -3600000, 177900000), (424800000 + 548600000, -31600000, 941800000), (375300000 + 483400000, 0, 858700000), (117800000 + 81000000, -92200000, 106600000), (1502500000 + 2224100000, 16800000, 3743400000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries in department and line order for nia/2012/2/2/2
example : ([(12297600000 + 13390300000, 2621000000, 28308900000), (6845100000 + 6061900000, 63500000, 12970500000), (89282200000 + 108378600000, 4589400000, 202250200000), (1713300000 + 1862900000, 129500000, 3705700000), (26232900000 + 25703000000, 431200000, 52367100000), (41330300000 + 40607900000, 2724300000, 84662500000), (11747700000 + 19339100000, -2350700000, 28736100000), (9850600000 + 11311300000, -871700000, 20290200000), (23855900000 + 33796000000, -9324000000, 48327900000), (178422700000 + 216860700000, 16241900000, 411525300000), (4132600000 + 3617100000, 1233800000, 8983500000), (38257300000 + 39004800000, -7325600000, 69936500000), (7198100000 + 7535100000, 1415400000, 16148600000), (69391600000 + 67469500000, 14755900000, 151617000000), (23445100000 + 33861000000, 3526800000, 60832900000), (12000000000 + 11087600000, -2474600000, 20613000000), (143145000000 + 191413900000, -8156800000, 326402100000), (20151300000 + 19625100000, 3905000000, 43681400000), (6027700000 + 4166700000, -973300000, 9221100000), (3775100000 + 4458700000, 2220900000, 10454700000), (2141600000 + 2714900000, 354700000, 5211200000), (76000000 + 97300000, 2600000, 175900000), (403800000 + 574700000, -115100000, 863400000), (378400000 + 475800000, -12000000, 842200000), (40400000 + 0, 33800000, 74200000), (1500900000 + 2232900000, 158500000, 3892300000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries in department and line order for nia/2012/2/2/3
example : ([(29516500000, 5744100000, 35260600000), (287300000, -217700000, 69600000), (1520700000, 419600000, 1940300000), (0, 0, 0), (18564100000, -475500000, 18088600000), (8615700000, 58100000, 8673800000), (1584300000, 293100000, 1877400000), (8143600000, 472300000, 8615900000), (20278100000, 996900000, 21275000000), (51465400000, 1051200000, 52516600000), (0, 0, 0), (30952800000, 3538200000, 34491000000), (2910700000, -568300000, 2342400000), (4491800000, 576100000, 5067900000), (2171100000, 920900000, 3092000000), (6698000000, -169000000, 6529000000), (11058500000, -912800000, 10145700000), (8450800000, -503900000, 7946900000), (1472500000, -450000000, 1022500000), (1924800000, -177000000, 1747800000), (201000000, -196500000, 4500000), (0, 600000, 600000), (363800000, 14100000, 377900000), (208000000, 0, 208000000), (739600000, -100000, 739500000), (8100000, 90500000, 98600000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2012 .supply).map Figure.source = [.march, .july] := by decide +kernel
example : (forYear (assent .revision) 2012 .supply).map Figure.source = [.revision] := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2012 .resources).map Figure.source = [.march, .july] := by decide +kernel
example : (forYear (assent .revision) 2012 .resources).map Figure.source = [.revision] := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2012 .accruing).map Figure.source = [.july] := by decide +kernel
example : (forYear (assent .revision) 2012 .accruing).map Figure.source = [.revision] := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2012 .borrowing).map Figure.source = [.march, .july] := by decide +kernel
example : (forYear (assent .revision) 2012 .borrowing).map Figure.source = [.march, .july] := by decide +kernel
example : forYear ((assent .july).addDays (-1)) 2010 .resources = [] := by decide +kernel
example : (forYear (assent .july) 2010 .resources).map Figure.pence = [1783699470] := by decide +kernel
example : lineCap .agricultureAndRuralDevelopment = some 1414014257 := by decide +kernel
example : fitsSectionSix ⟨.agricultureAndRuralDevelopment, 2010, .established, false, 1414014256, 1⟩ = .established := by decide +kernel
example : fitsSectionSix ⟨.agricultureAndRuralDevelopment, 2010, .established, false, 1414014256, 2⟩ = .ruledOut := by decide +kernel
example : lineCap .education = some 369685213 := by decide +kernel
example : fitsSectionSix ⟨.education, 2010, .established, false, 369685212, 1⟩ = .established := by decide +kernel
example : fitsSectionSix ⟨.education, 2010, .established, false, 369685212, 2⟩ = .ruledOut := by decide +kernel
example : 369685214 < 1783699470 ∧ fitsSectionSix ⟨.education, 2010, .established, false, 0, 369685214⟩ = .ruledOut := by decide +kernel
example : fitsSectionSix ⟨.education, 2010, .unverified, false, 0, 1⟩ = .unverified := by decide +kernel
example : fitsSectionSix ⟨.education, 2010, .ruledOut, false, 0, 1⟩ = .ruledOut := by decide +kernel
example : fitsSectionSix ⟨.education, 2010, .established, true, 0, 1⟩ = .ruledOut := by decide +kernel
example : fitsSectionSix ⟨.education, 2011, .established, false, 0, 1⟩ = .ruledOut := by decide +kernel
example : fitsSectionSix ⟨.other, 2010, .established, false, 0, 1⟩ = .ruledOut := by decide +kernel
example : withinCredit .first 332733099999 1 ∧ ¬ withinCredit .first 332733099999 2 := by decide +kernel
example : withinCredit .second 407084699999 1 ∧ ¬ withinCredit .second 407084699999 2 := by decide +kernel
example : yearEnd.weekday.toOrdinal.val = 6 := by decide +kernel
example : repaymentDeadline .established (fun _ => .ruledOut) = some yearEnd := by decide +kernel
example : repaymentDeadline .established (fun _ => .unverified) = none := by decide +kernel
example : repayment (some yearEnd) yearEnd .established 100 1 101 = .established := by decide +kernel
example : repayment (some yearEnd) yearEnd .established 100 1 100 = .ruledOut := by decide +kernel
example : repayment (some yearEnd) yearEnd .ruledOut 100 1 101 = .ruledOut := by decide +kernel
example : repayment (some yearEnd) (yearEnd.addDays 1) .established 100 1 101 = .ruledOut := by decide +kernel
example : repayment none (yearEnd.addDays 1) .established 100 1 101 = .unverified := by decide +kernel
example : saved (assent .repeal) .previousOperation .established .ruledOut = .established := by decide +kernel
example : saved (assent .repeal) .dulyDone .established .ruledOut = .established := by decide +kernel
example : saved (assent .repeal) .accruedRight .established .ruledOut = .established := by decide +kernel
example : saved (assent .repeal) .incurredObligation .established .ruledOut = .established := by decide +kernel
example : saved (assent .repeal) .penalty .established .ruledOut = .established := by decide +kernel
example : saved (assent .repeal) .relatedRemedy .established .ruledOut = .established := by decide +kernel
example : saved (assent .repeal) .incurredObligation .unverified .ruledOut = .unverified := by decide +kernel
example : saved (assent .repeal) .relatedRemedy .established .established = .ruledOut := by decide +kernel
example : saved (assent .repeal) .reviveEarlierAct .established .ruledOut = .ruledOut := by decide +kernel
example : saved (assent .repeal) .newGrant .established .ruledOut = .ruledOut := by decide +kernel
example : saved (assent .repeal) .continuingInstrument .established .ruledOut = .ruledOut := by decide +kernel
