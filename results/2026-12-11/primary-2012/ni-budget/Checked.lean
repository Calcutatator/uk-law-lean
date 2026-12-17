import UKLaw.Legislation.NorthernIrelandBudget2012

open Std.Time UKLaw.Legislation.NorthernIrelandBudget2012
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 1000000

example : assent .march = ⟨2012, 3, 20, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .march) .commencement .statutoryDefault = .dated .commencement ⟨2012, 3, 20, by decide +kernel⟩ := by decide +kernel
example : assent .july = ⟨2012, 7, 20, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .july) .commencement .statutoryDefault = .dated .commencement ⟨2012, 7, 20, by decide +kernel⟩ := by decide +kernel
example : assent .revision = ⟨2013, 3, 14, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .revision) .commencement .statutoryDefault = .dated .commencement ⟨2013, 3, 14, by decide +kernel⟩ := by decide +kernel
example : assent .repeal = ⟨2015, 7, 24, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .repeal) .commencement .statutoryDefault = .dated .commencement ⟨2015, 7, 24, by decide +kernel⟩ := by decide +kernel
example : status .first ((assent .march).addDays (-1)) = .beforeAssent ∧ status .first (assent .march) = .commenced := by decide +kernel
example : status .first ((assent .repeal).addDays (-1)) = .commenced ∧ status .first ⟨2015, 7, 24, by decide +kernel⟩ = .repealed := by decide +kernel
example : status .second ((assent .july).addDays (-1)) = .beforeAssent ∧ status .second (assent .july) = .commenced := by decide +kernel
example : status .second ((assent .repeal).addDays (-1)) = .commenced ∧ status .second ⟨2015, 7, 24, by decide +kernel⟩ = .repealed := by decide +kernel
example : earlierRepealOccurred (assent .repeal) 5 ∧ earlierRepealOccurred (assent .repeal) 7 := by decide +kernel
example : grants = [
  ⟨.march, 1, 2012, .supply, 1524404000000⟩,
  ⟨.march, 2, 2012, .resources, 1622094400000⟩,
  ⟨.march, 3, 2012, .accruing, 222132100000⟩,
  ⟨.march, 4, 2013, .supply, 698746900000⟩,
  ⟨.march, 5, 2013, .borrowing, 349373400000⟩,
  ⟨.march, 6, 2013, .resources, 745134600000⟩,
  ⟨.july, 1, 2013, .supply, 820378700000⟩,
  ⟨.july, 2, 2013, .borrowing, 410189300000⟩,
  ⟨.july, 3, 2013, .resources, 842415600000⟩,
  ⟨.july, 4, 2013, .accruing, 216005400000⟩,
  ⟨.july, 5, 2011, .resources, 1300491826⟩,
  ⟨.revision, 1, 2013, .supply, 1545975800000⟩,
  ⟨.revision, 2, 2013, .resources, 1657296500000⟩,
  ⟨.revision, 3, 2013, .accruing, 227097700000⟩] := by decide +kernel
-- nia/2012/2/1/2 in pence
example : ([32950300000, 12664200000, 208314000000, 14433900000, 107443100000, 46956100000, 23164300000, 9100000000, 424434900000, 0, 13445500000, 148426400000, 90764300000, 372935900000, 9151200000, 4391500000, 177900000, 941800000, 858700000, 106600000, 3743400000] : List Int).sum = 1524404000000 := by decide +kernel
example : ([1890000000, 274900000, 5925600000, 1070000000, 5546800000, -1309800000, -1365600000, 2100000000, 23118200000, 0, 417500000, 10867200000, -3968400000, 14200000, 185700000, 112500000, -3600000, -31600000, 0, -92200000, 16800000] : List Int).sum = 44768200000 := by decide +kernel
-- nia/2012/2/2/2 in pence
example : ([28308900000, 12970500000, 202250200000, 3705700000, 52367100000, 84662500000, 28736100000, 20290200000, 48327900000, 411525300000, 8983500000, 69936500000, 16148600000, 151617000000, 60832900000, 20613000000, 326402100000, 43681400000, 9221100000, 10454700000, 5211200000, 175900000, 863400000, 842200000, 74200000, 3892300000] : List Int).sum = 1622094400000 := by decide +kernel
example : ([2621000000, 63500000, 4589400000, 129500000, 431200000, 2724300000, -2350700000, -871700000, -9324000000, 16241900000, 1233800000, -7325600000, 1415400000, 14755900000, 3526800000, -2474600000, -8156800000, 3905000000, -973300000, 2220900000, 354700000, 2600000, -115100000, -12000000, 33800000, 158500000] : List Int).sum = 22804400000 := by decide +kernel
-- nia/2012/2/2/3 in pence
example : ([35260600000, 69600000, 1940300000, 0, 18088600000, 8673800000, 1877400000, 8615900000, 21275000000, 52516600000, 0, 34491000000, 2342400000, 5067900000, 3092000000, 6529000000, 10145700000, 7946900000, 1022500000, 1747800000, 4500000, 600000, 377900000, 208000000, 739500000, 98600000] : List Int).sum = 222132100000 := by decide +kernel
example : ([5744100000, -217700000, 419600000, 0, -475500000, 58100000, 293100000, 472300000, 996900000, 1051200000, 0, 3538200000, -568300000, 576100000, 920900000, -169000000, -912800000, -503900000, -450000000, -177000000, -196500000, 600000, 14100000, 0, -100000, 90500000] : List Int).sum = 10504900000 := by decide +kernel
-- nia/2012/2/3/2 in pence
example : ([14827600000, 5698900000, 93741300000, 6495300000, 48349400000, 21130200000, 10423900000, 4095000000, 203728800000, 0, 6050500000, 66791900000, 40843900000, 167821200000, 4118000000, 1976200000, 80100000, 423800000, 386400000, 80000000, 1684500000] : List Int).sum = 698746900000 := by decide +kernel
-- nia/2012/2/4/2 in pence
example : ([12739000000, 5836700000, 91012600000, 1667600000, 23565200000, 38098100000, 12931200000, 9130600000, 21747600000, 197532100000, 4042600000, 31471400000, 7266900000, 68227700000, 27374800000, 12100000000, 146880900000, 19656600000, 4149500000, 4704600000, 2345000000, 79200000, 388500000, 379000000, 55700000, 1751500000] : List Int).sum = 745134600000 := by decide +kernel
-- nia/2012/4/1/2 in pence
example : ([16073200000, 8039800000, 108305700000, 9844600000, 55185500000, 4700400000, 13258500000, 28851300000, 225102500000, 0, 6655600000, 74520600000, 50665200000, 208467000000, 4865900000, 2550300000, 86600000, 540100000, 466100000, 118300000, 2081500000] : List Int).sum = 820378700000 := by decide +kernel
-- nia/2012/4/2/2 in pence
example : ([13652600000, 8185800000, 106795000000, 1989500000, 23694800000, 40257800000, 12641600000, 11501800000, 22708300000, 218964600000, 4213600000, 37635000000, 7808100000, 71703100000, 24749200000, 10953400000, 194789300000, 14951300000, 6132800000, 3664600000, 2360500000, 94700000, 580500000, 462400000, 6500000, 1918800000] : List Int).sum = 842415600000 := by decide +kernel
-- nia/2012/4/2/3 in pence
example : ([30594200000, 64800000, 1520700000, 0, 19240000000, 8624000000, 1734300000, 8210100000, 20820600000, 51465700000, 0, 33725600000, 2911100000, 4291500000, 2735200000, 7252200000, 10189400000, 7723000000, 1396700000, 2133800000, 1000000, 0, 363800000, 245900000, 753700000, 8100000] : List Int).sum = 216005400000 := by decide +kernel
-- nia/2012/4/3/2 in pence
example : ([279430736, 1021061090] : List Int).sum = 1300491826 := by decide +kernel
-- nia/2013/4/1/2 in pence
example : ([27846100000, 14445800000, 208253600000, 17648100000, 107140500000, 22019000000, 21951500000, 9500000000, 470428500000, 0, 13937700000, 143221800000, 91286500000, 379737500000, 8473200000, 4418700000, 151500000, 851700000, 823100000, 159400000, 3681600000] : List Int).sum = 1545975800000 := by decide +kernel
example : ([-3054700000, 707100000, 6206600000, 1308200000, 3605600000, -3811600000, -1730900000, -23446300000, 41597200000, 0, 1231600000, 1909300000, -222600000, 3449300000, -510700000, -107800000, -15200000, -112200000, -29400000, -38900000, -84400000] : List Int).sum = 26850200000 := by decide +kernel
-- nia/2013/4/2/2 in pence
example : ([24808900000, 14635000000, 204326300000, 3732600000, 48438900000, 97733600000, 23540900000, 23077200000, 44560000000, 459097400000, 8086200000, 60749000000, 15677400000, 148071000000, 52853600000, 21470000000, 342909100000, 34293600000, 10297700000, 8947400000, 4532200000, 156900000, 836700000, 841400000, 0, 3623500000] : List Int).sum = 1657296500000 := by decide +kernel
example : ([-1582700000, 612500000, 6518700000, 75500000, 1178900000, 19377700000, -2031900000, 2444800000, 104100000, 42600700000, -170000000, -8357400000, 602400000, 8140200000, 729600000, -1583400000, 1238900000, -314300000, 15400000, 578200000, -173300000, -17000000, -132300000, 0, -62200000, -46800000] : List Int).sum = 69746300000 := by decide +kernel
-- nia/2013/4/2/3 in pence
example : ([32978500000, 75700000, 1703700000, 0, 19061100000, 11418600000, 2259600000, 9028600000, 22550000000, 53537700000, 0, 34431000000, 2425300000, 5074100000, 3625000000, 6911100000, 9362200000, 7388000000, 1757000000, 1904000000, 4000000, 0, 361200000, 245900000, 916800000, 78600000] : List Int).sum = 227097700000 := by decide +kernel
example : ([2384300000, 10900000, 183000000, 0, -178900000, 2794600000, 525300000, 818500000, 1729400000, 2072000000, 0, 705400000, -485800000, 782600000, 889800000, -341100000, -827200000, -335000000, 360300000, -229800000, 3000000, 0, -2600000, 0, 163100000, 70500000] : List Int).sum = 11092300000 := by decide +kernel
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
-- Revised entries compared in printed order for nia/2012/2/1/2
example : ([(12544900000 + 18515400000, 1890000000, 32950300000), (7046500000 + 5342800000, 274900000, 12664200000), (90899500000 + 111488900000, 5925600000, 208314000000), (5796100000 + 7567800000, 1070000000, 14433900000), (46916700000 + 54979600000, 5546800000, 107443100000), (12166700000 + 36099200000, -1309800000, 46956100000), (11458600000 + 13071300000, -1365600000, 23164300000), (4725000000 + 2275000000, 2100000000, 9100000000), (184185000000 + 217131700000, 23118200000, 424434900000), (0 + 0, 0, 0), (7027300000 + 6000700000, 417500000, 13445500000), (70974000000 + 66585200000, 10867200000, 148426400000), (38423700000 + 56309000000, -3968400000, 90764300000), (164629100000 + 208292600000, 14200000, 372935900000), (4119800000 + 4845700000, 185700000, 9151200000), (2056400000 + 2222600000, 112500000, 4391500000), (76600000 + 104900000, -3600000, 177900000), (424800000 + 548600000, -31600000, 941800000), (375300000 + 483400000, 0, 858700000), (117800000 + 81000000, -92200000, 106600000), (1502500000 + 2224100000, 16800000, 3743400000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries compared in printed order for nia/2012/2/2/2
example : ([(12297600000 + 13390300000, 2621000000, 28308900000), (6845100000 + 6061900000, 63500000, 12970500000), (89282200000 + 108378600000, 4589400000, 202250200000), (1713300000 + 1862900000, 129500000, 3705700000), (26232900000 + 25703000000, 431200000, 52367100000), (41330300000 + 40607900000, 2724300000, 84662500000), (11747700000 + 19339100000, -2350700000, 28736100000), (9850600000 + 11311300000, -871700000, 20290200000), (23855900000 + 33796000000, -9324000000, 48327900000), (178422700000 + 216860700000, 16241900000, 411525300000), (4132600000 + 3617100000, 1233800000, 8983500000), (38257300000 + 39004800000, -7325600000, 69936500000), (7198100000 + 7535100000, 1415400000, 16148600000), (69391600000 + 67469500000, 14755900000, 151617000000), (23445100000 + 33861000000, 3526800000, 60832900000), (12000000000 + 11087600000, -2474600000, 20613000000), (143145000000 + 191413900000, -8156800000, 326402100000), (20151300000 + 19625100000, 3905000000, 43681400000), (6027700000 + 4166700000, -973300000, 9221100000), (3775100000 + 4458700000, 2220900000, 10454700000), (2141600000 + 2714900000, 354700000, 5211200000), (76000000 + 97300000, 2600000, 175900000), (403800000 + 574700000, -115100000, 863400000), (378400000 + 475800000, -12000000, 842200000), (40400000 + 0, 33800000, 74200000), (1500900000 + 2232900000, 158500000, 3892300000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries compared in printed order for nia/2012/2/2/3
example : ([(29516500000, 5744100000, 35260600000), (287300000, -217700000, 69600000), (1520700000, 419600000, 1940300000), (0, 0, 0), (18564100000, -475500000, 18088600000), (8615700000, 58100000, 8673800000), (1584300000, 293100000, 1877400000), (8143600000, 472300000, 8615900000), (20278100000, 996900000, 21275000000), (51465400000, 1051200000, 52516600000), (0, 0, 0), (30952800000, 3538200000, 34491000000), (2910700000, -568300000, 2342400000), (4491800000, 576100000, 5067900000), (2171100000, 920900000, 3092000000), (6698000000, -169000000, 6529000000), (11058500000, -912800000, 10145700000), (8450800000, -503900000, 7946900000), (1472500000, -450000000, 1022500000), (1924800000, -177000000, 1747800000), (201000000, -196500000, 4500000), (0, 600000, 600000), (363800000, 14100000, 377900000), (208000000, 0, 208000000), (739600000, -100000, 739500000), (8100000, 90500000, 98600000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries compared in printed order for nia/2013/4/1/2
example : ([(14827600000 + 16073200000, -3054700000, 27846100000), (5698900000 + 8039800000, 707100000, 14445800000), (93741300000 + 108305700000, 6206600000, 208253600000), (6495300000 + 9844600000, 1308200000, 17648100000), (48349400000 + 55185500000, 3605600000, 107140500000), (21130200000 + 4700400000, -3811600000, 22019000000), (10423900000 + 13258500000, -1730900000, 21951500000), (4095000000 + 28851300000, -23446300000, 9500000000), (203728800000 + 225102500000, 41597200000, 470428500000), (0 + 0, 0, 0), (6050500000 + 6655600000, 1231600000, 13937700000), (66791900000 + 74520600000, 1909300000, 143221800000), (40843900000 + 50665200000, -222600000, 91286500000), (167821200000 + 208467000000, 3449300000, 379737500000), (4118000000 + 4865900000, -510700000, 8473200000), (1976200000 + 2550300000, -107800000, 4418700000), (80100000 + 86600000, -15200000, 151500000), (423800000 + 540100000, -112200000, 851700000), (386400000 + 466100000, -29400000, 823100000), (80000000 + 118300000, -38900000, 159400000), (1684500000 + 2081500000, -84400000, 3681600000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries compared in printed order for nia/2013/4/2/2
example : ([(12739000000 + 13652600000, -1582700000, 24808900000), (5836700000 + 8185800000, 612500000, 14635000000), (91012600000 + 106795000000, 6518700000, 204326300000), (1667600000 + 1989500000, 75500000, 3732600000), (23565200000 + 23694800000, 1178900000, 48438900000), (38098100000 + 40257800000, 19377700000, 97733600000), (12931200000 + 12641600000, -2031900000, 23540900000), (9130600000 + 11501800000, 2444800000, 23077200000), (21747600000 + 22708300000, 104100000, 44560000000), (197532100000 + 218964600000, 42600700000, 459097400000), (4042600000 + 4213600000, -170000000, 8086200000), (31471400000 + 37635000000, -8357400000, 60749000000), (7266900000 + 7808100000, 602400000, 15677400000), (68227700000 + 71703100000, 8140200000, 148071000000), (27374800000 + 24749200000, 729600000, 52853600000), (12100000000 + 10953400000, -1583400000, 21470000000), (146880900000 + 194789300000, 1238900000, 342909100000), (19656600000 + 14951300000, -314300000, 34293600000), (4149500000 + 6132800000, 15400000, 10297700000), (4704600000 + 3664600000, 578200000, 8947400000), (2345000000 + 2360500000, -173300000, 4532200000), (79200000 + 94700000, -17000000, 156900000), (388500000 + 580500000, -132300000, 836700000), (379000000 + 462400000, 0, 841400000), (55700000 + 6500000, -62200000, 0), (1751500000 + 1918800000, -46800000, 3623500000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries compared in printed order for nia/2013/4/2/3
example : ([(30594200000, 2384300000, 32978500000), (64800000, 10900000, 75700000), (1520700000, 183000000, 1703700000), (0, 0, 0), (19240000000, -178900000, 19061100000), (8624000000, 2794600000, 11418600000), (1734300000, 525300000, 2259600000), (8210100000, 818500000, 9028600000), (20820600000, 1729400000, 22550000000), (51465700000, 2072000000, 53537700000), (0, 0, 0), (33725600000, 705400000, 34431000000), (2911100000, -485800000, 2425300000), (4291500000, 782600000, 5074100000), (2735200000, 889800000, 3625000000), (7252200000, -341100000, 6911100000), (10189400000, -827200000, 9362200000), (7723000000, -335000000, 7388000000), (1396700000, 360300000, 1757000000), (2133800000, -229800000, 1904000000), (1000000, 3000000, 4000000), (0, 0, 0), (363800000, -2600000, 361200000), (245900000, 0, 245900000), (753700000, 163100000, 916800000), (8100000, 70500000, 78600000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
example : (forService ((assent .revision).addDays (-1)) 2013 .supply).map Grant.source = [.march, .july] := by decide +kernel
example : (forService (assent .revision) 2013 .supply).map Grant.source = [.revision] := by decide +kernel
example : (forService ((assent .revision).addDays (-1)) 2013 .resources).map Grant.source = [.march, .july] := by decide +kernel
example : (forService (assent .revision) 2013 .resources).map Grant.source = [.revision] := by decide +kernel
example : (forService ((assent .revision).addDays (-1)) 2013 .accruing).map Grant.source = [.july] := by decide +kernel
example : (forService (assent .revision) 2013 .accruing).map Grant.source = [.revision] := by decide +kernel
example : (forService ((assent .revision).addDays (-1)) 2013 .borrowing).map Grant.source = [.march, .july] := by decide +kernel
example : (forService (assent .revision) 2013 .borrowing).map Grant.source = [.march, .july] := by decide +kernel
example : (forService (assent .july) 2011 .resources).map Grant.pence = [1300491826] := by decide +kernel
example : withinBorrowingCap .first 349373399999 1 ∧ ¬ withinBorrowingCap .first 349373399999 2 := by decide +kernel
example : withinBorrowingCap .second 410189299999 1 ∧ ¬ withinBorrowingCap .second 410189299999 2 := by decide +kernel

-- Conditional calendar, assuming Tuesday is not a public holiday.
private def holiday (d : PlainDate) : UKLaw.Finding :=
  if d == yearEnd.addDays 1 then .established else .ruledOut
example : yearEnd.weekday.toOrdinal.val = 7 := by decide +kernel
example : repaymentDeadline .ruledOut holiday = some yearEnd := by decide +kernel
example : repaymentDeadline .established holiday = some ⟨2013, 4, 2, by decide +kernel⟩ := by decide +kernel
example : repaymentDeadline .unverified holiday = none := by decide +kernel
example : repaidInTime (some yearEnd) yearEnd 100 1 100 = .ruledOut := by decide +kernel
example : repaidInTime (some yearEnd) yearEnd 100 1 101 = .established := by decide +kernel
example : protectedBySaving (assent .repeal) .accrued .established .ruledOut = .established := by decide +kernel
example : protectedBySaving (assent .repeal) .accrued .unverified .ruledOut = .unverified := by decide +kernel
example : protectedBySaving (assent .repeal) .relatedRemedy .established .ruledOut = .established := by decide +kernel
example : protectedBySaving (assent .repeal) .continuingInstrument .established .ruledOut = .ruledOut := by decide +kernel
-- nisr/2012/233/article/2/1/a for nia/2012/3/section/10
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/1/b for nia/2012/3/section/13
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/1/c for nia/2012/3/section/14
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/a for nia/2012/3/section/2
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/b for nia/2012/3/section/3/1, nia/2012/3/section/3/2, nia/2012/3/section/3/3, nia/2012/3/section/3/4, nia/2012/3/section/3/9, nia/2012/3/section/3/10
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/c for nia/2012/3/section/3/5, nia/2012/3/section/3/7
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/233/article/2/2/d for nia/2012/3/section/9
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/e for nia/2012/3/section/20
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/f for nia/2012/3/section/21
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/g for nia/2012/3/section/24
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/h for nia/2012/3/section/32
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/i for nia/2012/3/section/33/2
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/j for nia/2012/3/section/3/6, nia/2012/3/section/3/8
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/233/article/2/2/j/i for nia/2012/3/schedule/2/paragraph/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/233/article/2/2/j/ii for nia/2012/3/schedule/2/paragraph/3/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/233/article/2/2/j/iii for nia/2012/3/schedule/2/paragraph/3/7, nia/2012/3/schedule/2/paragraph/3/8
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/j/iv for nia/2012/3/schedule/2/paragraph/4/a, nia/2012/3/schedule/2/paragraph/4/d
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/k for nia/2012/3/section/22
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/233/article/2/2/k/i for nia/2012/3/schedule/4/paragraph/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/233/article/2/2/k/ii for nia/2012/3/schedule/4/paragraph/17
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/k/iii for nia/2012/3/schedule/4/paragraph/18
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/k/iv for nia/2012/3/schedule/4/paragraph/19, nia/2012/3/schedule/4/paragraph/20
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/233/article/2/2/k/v for nia/2012/3/schedule/4/paragraph/37
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 7, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 7, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/1/a for nia/2012/3/section/5
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/1/b for nia/2012/3/section/7
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/1/c for nia/2012/3/section/12
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/1/d for nia/2012/3/section/15
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/1/e for nia/2012/3/section/16
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/1/f for nia/2012/3/section/33
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .remainder = .byDay ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/2/a for nia/2012/3/section/6
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/2/b for nia/2012/3/section/17
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/2/c for nia/2012/3/section/18
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 6, 30, by decide +kernel⟩ .whole = .firstOn ⟨2012, 6, 30, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/3/a/ii for nia/2012/3/schedule/4/paragraph/5, nia/2012/3/schedule/4/paragraph/6, nia/2012/3/schedule/4/paragraph/9
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 2, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/3/a/iii for nia/2012/3/schedule/4/paragraph/14
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 2, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/3/a/i for nia/2012/3/schedule/4/paragraph/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 2, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/3/b for nia/2012/3/section/22
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 2, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/3/a/ii for nia/2012/3/schedule/4/paragraph/5, nia/2012/3/schedule/4/paragraph/6, nia/2012/3/schedule/4/paragraph/9
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .remainder = .byDay ⟨2012, 7, 23, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/3/a/iii for nia/2012/3/schedule/4/paragraph/14
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .remainder = .byDay ⟨2012, 7, 23, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/3/a/i for nia/2012/3/schedule/4/paragraph/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/3/b for nia/2012/3/section/22
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/4/a/i for nia/2012/3/schedule/4/paragraph/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2012/265/article/2/4/a/ii for nia/2012/3/schedule/4/paragraph/2, nia/2012/3/schedule/4/paragraph/3, nia/2012/3/schedule/4/paragraph/4, nia/2012/3/schedule/4/paragraph/7, nia/2012/3/schedule/4/paragraph/8, nia/2012/3/schedule/4/paragraph/10, nia/2012/3/schedule/4/paragraph/11, nia/2012/3/schedule/4/paragraph/12, nia/2012/3/schedule/4/paragraph/13
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .whole = .firstOn ⟨2012, 7, 23, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/4/a/iii for nia/2012/3/schedule/4/paragraph/15, nia/2012/3/schedule/4/paragraph/16
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .whole = .firstOn ⟨2012, 7, 23, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/265/article/2/4/b for nia/2012/3/section/22
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2012, 7, 23, by decide +kernel⟩ .qualified = .partialOnly := by decide +kernel
-- nisr/2013/83/article/2 for nia/2012/3/section/22
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2013, 3, 27, by decide +kernel⟩ .remainder = .byDay ⟨2013, 3, 27, by decide +kernel⟩ := by decide +kernel
-- nisr/2013/83/article/2/b/i for nia/2012/3/schedule/4/paragraph/1
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2013, 3, 27, by decide +kernel⟩ .remainder = .byDay ⟨2013, 3, 27, by decide +kernel⟩ := by decide +kernel
-- nisr/2013/83/article/2/b/ii for nia/2012/3/schedule/4/paragraph/21, nia/2012/3/schedule/4/paragraph/22, nia/2012/3/schedule/4/paragraph/23, nia/2012/3/schedule/4/paragraph/24, nia/2012/3/schedule/4/paragraph/25, nia/2012/3/schedule/4/paragraph/26, nia/2012/3/schedule/4/paragraph/27, nia/2012/3/schedule/4/paragraph/28
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2013, 3, 27, by decide +kernel⟩ .whole = .firstOn ⟨2013, 3, 27, by decide +kernel⟩ := by decide +kernel
-- nisr/2013/83/article/2/b/iii for nia/2012/3/schedule/4/paragraph/29, nia/2012/3/schedule/4/paragraph/30, nia/2012/3/schedule/4/paragraph/31, nia/2012/3/schedule/4/paragraph/32, nia/2012/3/schedule/4/paragraph/33, nia/2012/3/schedule/4/paragraph/34, nia/2012/3/schedule/4/paragraph/35, nia/2012/3/schedule/4/paragraph/36
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2013, 3, 27, by decide +kernel⟩ .whole = .firstOn ⟨2013, 3, 27, by decide +kernel⟩ := by decide +kernel
-- nisr/2014/203/article/2 for nia/2012/3/section/27
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2014, 7, 24, by decide +kernel⟩ .whole = .firstOn ⟨2014, 7, 24, by decide +kernel⟩ := by decide +kernel
-- nisr/2015/206/article/2 for nia/2012/3/section/8
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ .remainder = .byDay ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- nisr/2012/445/article/2 for nia/2012/5/section/1, nia/2012/5/section/2
example : orderEvidence ⟨2026, 12, 11, by decide +kernel⟩ ⟨2013, 1, 1, by decide +kernel⟩ .remainder = .byDay ⟨2013, 1, 1, by decide +kernel⟩ := by decide +kernel
