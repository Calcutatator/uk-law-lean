import UKLaw.Legislation.NorthernIrelandBudget2010

open Std.Time UKLaw.Legislation.NorthernIrelandBudget2010
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 1000000

example : assent .march = ⟨2010, 3, 12, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .march) .commencement .statutoryDefault = .dated .commencement ⟨2010, 3, 12, by decide +kernel⟩ := by decide +kernel
example : assent .justice = ⟨2010, 3, 26, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .justice) .commencement .statutoryDefault = .dated .commencement ⟨2010, 3, 26, by decide +kernel⟩ := by decide +kernel
example : assent .june = ⟨2010, 6, 28, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .june) .commencement .statutoryDefault = .dated .commencement ⟨2010, 6, 28, by decide +kernel⟩ := by decide +kernel
example : assent .revision = ⟨2011, 3, 22, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .revision) .commencement .statutoryDefault = .dated .commencement ⟨2011, 3, 22, by decide +kernel⟩ := by decide +kernel
example : assent .repeal = ⟨2013, 7, 18, by decide +kernel⟩ ∧ readTiming .northernIrelandAct (assent .repeal) .commencement .statutoryDefault = .dated .commencement ⟨2013, 7, 18, by decide +kernel⟩ := by decide +kernel
example : status .first ((assent .march).addDays (-1)) = .beforeAssent ∧ status .first (assent .march) = .commenced := by decide +kernel
example : status .first ((assent .repeal).addDays (-1)) = .commenced ∧ status .first ⟨2013, 7, 18, by decide +kernel⟩ = .repealed := by decide +kernel
example : status .second ((assent .justice).addDays (-1)) = .beforeAssent ∧ status .second (assent .justice) = .commenced := by decide +kernel
example : status .second ((assent .repeal).addDays (-1)) = .commenced ∧ status .second ⟨2013, 7, 18, by decide +kernel⟩ = .repealed := by decide +kernel
example : status .third ((assent .june).addDays (-1)) = .beforeAssent ∧ status .third (assent .june) = .commenced := by decide +kernel
example : status .third ((assent .repeal).addDays (-1)) = .commenced ∧ status .third ⟨2013, 7, 18, by decide +kernel⟩ = .repealed := by decide +kernel
example : figures = [
  ⟨.march, 1, 2010, .supply, 1377205400000⟩,
  ⟨.march, 2, 2010, .resources, 1556707100000⟩,
  ⟨.march, 3, 2010, .accruing, 271542800000⟩,
  ⟨.march, 4, 2011, .supply, 619797100000⟩,
  ⟨.march, 5, 2011, .borrowing, 309898500000⟩,
  ⟨.march, 6, 2011, .resources, 666211400000⟩,
  ⟨.justice, 2, 2011, .supply, 143277800000⟩,
  ⟨.justice, 3, 2011, .resources, 136987100000⟩,
  ⟨.justice, 4, 2011, .accruing, 4400600000⟩,
  ⟨.june, 1, 2011, .supply, 701916300000⟩,
  ⟨.june, 2, 2011, .borrowing, 350958100000⟩,
  ⟨.june, 3, 2011, .resources, 756948300000⟩,
  ⟨.june, 4, 2011, .accruing, 239872100000⟩,
  ⟨.june, 5, 2009, .supply, 1627204974⟩,
  ⟨.revision, 1, 2011, .supply, 1534541700000⟩,
  ⟨.revision, 2, 2011, .resources, 1623323600000⟩,
  ⟨.revision, 3, 2011, .accruing, 235622600000⟩] := by decide +kernel
-- nia/2010/6/1/2 in pence
example : ([22521300000, 16378800000, 204471100000, 13579100000, 100500000000, 28472900000, 27368900000, 11300000000, 458705900000, 0, 14676600000, 97620000000, 366717200000, 8539500000, 4167900000, 148200000, 956700000, 899700000, 181600000] : List Int).sum = 1377205400000 := by decide +kernel
example : ([-5716800000, -1639300000, 33500000, -873900000, 11422800000, -929600000, 5991500000, -3700000000, 70776700000, 0, -239700000, -5645400000, -9717900000, -1384600000, 200400000, 12200000, 7000000, 0, 34300000] : List Int).sum = 58631200000 := by decide +kernel
-- nia/2010/6/2/2 in pence
example : ([27570600000, 15155200000, 200868700000, 4257300000, 46777400000, 83318200000, 29195900000, 18218800000, 6747100000, 40156000000, 450063300000, 9159800000, 9760000000, 17299900000, 174947000000, 25810600000, 317472800000, 50266500000, 13718400000, 8299100000, 5558600000, 154200000, 938700000, 958700000, 34300000] : List Int).sum = 1556707100000 := by decide +kernel
example : ([22800000, -1671600000, -236500000, 566400000, -3989400000, -214200000, -1039500000, 4833200000, 2845100000, -3914500000, 61759900000, 623300000, -31304300000, 615500000, -7361200000, -5092600000, -4476900000, 3380200000, 1502100000, 91200000, 794600000, 15600000, 3900000, 30400000, -20000000] : List Int).sum = 17763500000 := by decide +kernel
-- nia/2010/6/2/3 in pence
example : ([36946900000, 128500000, 22200000, 2800000, 17267500000, 9906300000, 4721600000, 4072700000, 3797300000, 18194000000, 52742400000, 0, 82890000000, 2486600000, 3149100000, 6220600000, 12944300000, 10532100000, 3361000000, 850900000, 2500000, 0, 353200000, 247200000, 703100000] : List Int).sum = 271542800000 := by decide +kernel
example : ([7268900000, 90600000, 22100000, 2800000, 34300000, -1344000000, 2716400000, 1512700000, 676500000, 1047200000, 3336600000, 0, 54154300000, -1285800000, 1167100000, -49700000, 257000000, -4703500000, 2683100000, -208600000, 1500000, 0, 0, 0, -46200000] : List Int).sum = 67333300000 := by decide +kernel
-- nia/2010/6/3/2 in pence
example : ([10134600000, 7370500000, 92012000000, 6110600000, 45225000000, 12812800000, 12316000000, 5085000000, 206417700000, 0, 6604500000, 43929000000, 165022700000, 3842800000, 1875600000, 66700000, 430500000, 404900000, 136200000] : List Int).sum = 619797100000 := by decide +kernel
-- nia/2010/6/4/2 in pence
example : ([11932500000, 6772600000, 90259800000, 1909200000, 21049800000, 36990500000, 13020700000, 7852500000, 2646000000, 18070200000, 202421700000, 4121600000, 4392000000, 7207200000, 50000000000, 11611800000, 140083300000, 22610000000, 6131700000, 3678800000, 2501400000, 68500000, 422400000, 431400000, 25800000] : List Int).sum = 666211400000 := by decide +kernel
-- nia/2010/8/1/2 in pence
example : ([134418200000, 5361000000, 3498600000] : List Int).sum = 143277800000 := by decide +kernel
-- nia/2010/8/2/2 in pence
example : ([128493000000, 4755500000, 3738600000] : List Int).sum = 136987100000 := by decide +kernel
-- nia/2010/8/2/3 in pence
example : ([4054900000, 337600000, 8100000] : List Int).sum = 4400600000 := by decide +kernel
-- nia/2010/11/1/2 in pence
example : ([14571900000, 9485000000, 104956200000, 9221300000, 54963100000, 14292900000, 12426100000, 7915000000, 186827000000, 0, 25187900000, 45837900000, 212121400000, 2922000000, 72700000, 550400000, 502400000, 63100000] : List Int).sum = 701916300000 := by decide +kernel
-- nia/2010/11/2/2 in pence
example : ([12518900000, 10856200000, 103357400000, 1557800000, 26369700000, 46100800000, 14703500000, 7501800000, 1323500000, 25244600000, 186827400000, 4397500000, 59695400000, 25679600000, 3392600000, 11487600000, 187576100000, 23706300000, 903000000, 2642500000, 72700000, 535500000, 469500000, 28400000] : List Int).sum = 756948300000 := by decide +kernel
-- nia/2010/11/2/3 in pence
example : ([49780700000, 687900000, 100000, 0, 17580500000, 8797500000, 1476400000, 2560000000, 2359800000, 19298800000, 50334100000, 0, 31314600000, 3772400000, 3188000000, 7150000000, 13107000000, 13474200000, 13628900000, 1000000, 0, 363800000, 285200000, 711200000] : List Int).sum = 239872100000 := by decide +kernel
-- nia/2010/11/3/2 in pence
example : ([1576757098, 50447876] : List Int).sum = 1627204974 := by decide +kernel
-- nia/2011/14/1/2 in pence
example : ([27877500000, 15658800000, 201998800000, 12880200000, 104259300000, 27037200000, 25463600000, 10500000000, 459020100000, 0, 15616300000, 157720000000, 85385800000, 371955100000, 9155100000, 4569700000, 170300000, 944100000, 833900000, 157000000, 3338900000] : List Int).sum = 1534541700000 := by decide +kernel
example : ([3171000000, -1196700000, 5030600000, -2451700000, 4071200000, -68500000, 721500000, -2500000000, 65775400000, 0, -16176100000, 23301800000, -4381100000, -5189000000, -48700000, -227900000, 30900000, -36800000, -73400000, -42300000, -159700000] : List Int).sum = 69550500000 := by decide +kernel
-- nia/2011/14/2/2 in pence
example : ([27327900000, 15211300000, 198404800000, 3807400000, 58295400000, 91845100000, 26105900000, 16974200000, 4916000000, 53013200000, 396494900000, 9183500000, 85016200000, 15995700000, 154203500000, 52100200000, 19708300000, 318100000000, 44780700000, 13394900000, 8389100000, 4759000000, 168900000, 897300000, 840900000, 53900000, 3335400000] : List Int).sum = 1623323600000 := by decide +kernel
example : ([2876500000, -2417500000, 4787600000, 340400000, 10875900000, 8753800000, -1618300000, 1619900000, 946500000, 9698400000, 7245800000, 664400000, 20928800000, -16891100000, 25710500000, -1292400000, -3391100000, -9559400000, -1535600000, 6360200000, -45200000, -384900000, 27700000, -60600000, -60000000, -300000, -403200000] : List Int).sum = 63176800000 := by decide +kernel
-- nia/2011/14/2/3 in pence
example : ([34725900000, 69400000, 1497900000, 0, 18438700000, 9036500000, 863100000, 4393800000, 4306400000, 40025600000, 50119800000, 0, 30080500000, 2124000000, 4730100000, 2646700000, 7132700000, 11044400000, 9783500000, 1184600000, 1847500000, 4500000, 0, 401200000, 285200000, 722500000, 158100000] : List Int).sum = 235622600000 := by decide +kernel
example : ([-15054800000, -618500000, 1497800000, 0, 858200000, 239000000, -613300000, 1833800000, 1946600000, 20726800000, -214300000, 0, -1234100000, -1648400000, 675200000, -541300000, -17300000, -2062600000, -3690700000, -12444300000, 1509900000, 3500000, 0, 37400000, 0, 11300000, 150000000] : List Int).sum = -8650100000 := by decide +kernel
-- Revised entries in department and line order for nia/2011/14/1/2
example : ([(10134600000 + 14571900000, 3171000000, 27877500000), (7370500000 + 9485000000, -1196700000, 15658800000), (92012000000 + 104956200000, 5030600000, 201998800000), (6110600000 + 9221300000, -2451700000, 12880200000), (45225000000 + 54963100000, 4071200000, 104259300000), (12812800000 + 14292900000, -68500000, 27037200000), (12316000000 + 12426100000, 721500000, 25463600000), (5085000000 + 7915000000, -2500000000, 10500000000), (206417700000 + 186827000000, 65775400000, 459020100000), (0 + 0, 0, 0), (6604500000 + 25187900000, -16176100000, 15616300000), (134418200000, 23301800000, 157720000000), (43929000000 + 45837900000, -4381100000, 85385800000), (165022700000 + 212121400000, -5189000000, 371955100000), (3842800000 + 5361000000, -48700000, 9155100000), (1875600000 + 2922000000, -227900000, 4569700000), (66700000 + 72700000, 30900000, 170300000), (430500000 + 550400000, -36800000, 944100000), (404900000 + 502400000, -73400000, 833900000), (136200000 + 63100000, -42300000, 157000000), (3498600000, -159700000, 3338900000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries in department and line order for nia/2011/14/2/2
example : ([(11932500000 + 12518900000, 2876500000, 27327900000), (6772600000 + 10856200000, -2417500000, 15211300000), (90259800000 + 103357400000, 4787600000, 198404800000), (1909200000 + 1557800000, 340400000, 3807400000), (21049800000 + 26369700000, 10875900000, 58295400000), (36990500000 + 46100800000, 8753800000, 91845100000), (13020700000 + 14703500000, -1618300000, 26105900000), (7852500000 + 7501800000, 1619900000, 16974200000), (2646000000 + 1323500000, 946500000, 4916000000), (18070200000 + 25244600000, 9698400000, 53013200000), (202421700000 + 186827400000, 7245800000, 396494900000), (4121600000 + 4397500000, 664400000, 9183500000), (4392000000 + 59695400000, 20928800000, 85016200000), (7207200000 + 25679600000, -16891100000, 15995700000), (128493000000, 25710500000, 154203500000), (50000000000 + 3392600000, -1292400000, 52100200000), (11611800000 + 11487600000, -3391100000, 19708300000), (140083300000 + 187576100000, -9559400000, 318100000000), (22610000000 + 23706300000, -1535600000, 44780700000), (6131700000 + 903000000, 6360200000, 13394900000), (3678800000 + 4755500000, -45200000, 8389100000), (2501400000 + 2642500000, -384900000, 4759000000), (68500000 + 72700000, 27700000, 168900000), (422400000 + 535500000, -60600000, 897300000), (431400000 + 469500000, -60000000, 840900000), (25800000 + 28400000, -300000, 53900000), (3738600000, -403200000, 3335400000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
-- Revised entries in department and line order for nia/2011/14/2/3
example : ([(49780700000, -15054800000, 34725900000), (687900000, -618500000, 69400000), (100000, 1497800000, 1497900000), (0, 0, 0), (17580500000, 858200000, 18438700000), (8797500000, 239000000, 9036500000), (1476400000, -613300000, 863100000), (2560000000, 1833800000, 4393800000), (2359800000, 1946600000, 4306400000), (19298800000, 20726800000, 40025600000), (50334100000, -214300000, 50119800000), (0, 0, 0), (31314600000, -1234100000, 30080500000), (3772400000, -1648400000, 2124000000), (4054900000, 675200000, 4730100000), (3188000000, -541300000, 2646700000), (7150000000, -17300000, 7132700000), (13107000000, -2062600000, 11044400000), (13474200000, -3690700000, 9783500000), (13628900000, -12444300000, 1184600000), (337600000, 1509900000, 1847500000), (1000000, 3500000, 4500000), (0, 0, 0), (363800000, 37400000, 401200000), (285200000, 0, 285200000), (711200000, 11300000, 722500000), (8100000, 150000000, 158100000)] : List (Int × Int × Int)).all (fun (old, delta, revised) => old + delta == revised) := by decide +kernel
example : actual.day = ⟨2010, 4, 12, by decide +kernel⟩ ∧ actual.made = ⟨2010, 3, 31, by decide +kernel⟩ := by decide +kernel
example : condition actual = .established ∧ justiceAuthority actual (assent .justice) = .ruledOut := by decide +kernel
example : justiceAuthority actual actual.made = .ruledOut := by decide +kernel
example : justiceAuthority actual (actual.day.addDays (-1)) = .ruledOut := by decide +kernel
example : justiceAuthority actual actual.day = .established := by decide +kernel
example : justiceAuthority actual ((assent .revision).addDays (-1)) = .established := by decide +kernel
example : justiceAuthority actual (assent .revision) = .ruledOut := by decide +kernel
example : condition {actual with day := yearStart.addDays (-1)} = .ruledOut := by decide +kernel
example : condition {actual with day := yearStart} = .established := by decide +kernel
example : condition {actual with day := yearEnd} = .established := by decide +kernel
example : condition {actual with day := yearEnd.addDays 1} = .ruledOut := by decide +kernel
example : justiceAuthority {actual with underSectionFour := .unverified} actual.day = .unverified := by decide +kernel
example : justiceAuthority {actual with removesReservation := .ruledOut} actual.day = .ruledOut := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2011 .supply).map Figure.source = [.march, .justice, .june] := by decide +kernel
example : (forYear (assent .revision) 2011 .supply).map Figure.source = [.revision] := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2011 .resources).map Figure.source = [.march, .justice, .june] := by decide +kernel
example : (forYear (assent .revision) 2011 .resources).map Figure.source = [.revision] := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2011 .accruing).map Figure.source = [.justice, .june] := by decide +kernel
example : (forYear (assent .revision) 2011 .accruing).map Figure.source = [.revision] := by decide +kernel
example : (forYear ((assent .revision).addDays (-1)) 2011 .borrowing).map Figure.source = [.march, .june] := by decide +kernel
example : (forYear (assent .revision) 2011 .borrowing).map Figure.source = [.march, .june] := by decide +kernel
example : (forYear (assent .justice) 2011 .resources).map Figure.source = [.march] := by decide +kernel
example : (forYear actual.day 2011 .resources).map Figure.source = [.march, .justice] := by decide +kernel
example : forYear ((assent .june).addDays (-1)) 2009 .supply = [] := by decide +kernel
example : (forYear (assent .june) 2009 .supply).map Figure.pence = [1627204974] := by decide +kernel
example : lineCap .departmentOfJustice false = 128493000000 := by decide +kernel
example : fitsCharge ⟨actual.day, .departmentOfJustice, .established, false, .established, 128492999999, 1⟩ = .established ∧ fitsCharge ⟨actual.day, .departmentOfJustice, .established, false, .established, 128492999999, 2⟩ = .ruledOut := by decide +kernel
example : lineCap .firstAndDeputyFirstMinister false = 4755500000 := by decide +kernel
example : fitsCharge ⟨actual.day, .firstAndDeputyFirstMinister, .established, false, .established, 4755499999, 1⟩ = .established ∧ fitsCharge ⟨actual.day, .firstAndDeputyFirstMinister, .established, false, .established, 4755499999, 2⟩ = .ruledOut := by decide +kernel
example : lineCap .prosecutionService false = 3738600000 := by decide +kernel
example : fitsCharge ⟨actual.day, .prosecutionService, .established, false, .established, 3738599999, 1⟩ = .established ∧ fitsCharge ⟨actual.day, .prosecutionService, .established, false, .established, 3738599999, 2⟩ = .ruledOut := by decide +kernel
example : lineCap .departmentOfJustice true = 4054900000 := by decide +kernel
example : fitsCharge ⟨actual.day, .departmentOfJustice, .established, true, .established, 4054899999, 1⟩ = .established ∧ fitsCharge ⟨actual.day, .departmentOfJustice, .established, true, .established, 4054899999, 2⟩ = .ruledOut := by decide +kernel
example : lineCap .firstAndDeputyFirstMinister true = 337600000 := by decide +kernel
example : fitsCharge ⟨actual.day, .firstAndDeputyFirstMinister, .established, true, .established, 337599999, 1⟩ = .established ∧ fitsCharge ⟨actual.day, .firstAndDeputyFirstMinister, .established, true, .established, 337599999, 2⟩ = .ruledOut := by decide +kernel
example : lineCap .prosecutionService true = 8100000 := by decide +kernel
example : fitsCharge ⟨actual.day, .prosecutionService, .established, true, .established, 8099999, 1⟩ = .established ∧ fitsCharge ⟨actual.day, .prosecutionService, .established, true, .established, 8099999, 2⟩ = .ruledOut := by decide +kernel
example : fitsCharge ⟨actual.day, .prosecutionService, .established, true, .unverified, 0, 1⟩ = .unverified := by decide +kernel
example : fitsCharge ⟨actual.day, .prosecutionService, .established, false, .unverified, 0, 1⟩ = .established := by decide +kernel
example : fitsCharge ⟨actual.day, .prosecutionService, .unverified, false, .established, 0, 1⟩ = .unverified := by decide +kernel
example : fitsCharge ⟨actual.made, .departmentOfJustice, .established, false, .established, 0, 1⟩ = .ruledOut := by decide +kernel
example : ([11932500000, 6772600000, 90259800000, 909200000, 21049800000, 36990500000, 13020700000, 7852500000, 2646000000, 18070200000, 202421700000, 4121600000, 4392000000, 7207200000, 50000000000, 11611800000, 140083300000, 22610000000, 6131700000, 3678800000, 2501400000, 68500000, 422400000, 431400000, 25800000] : List Nat).sum = 665211400000 := by decide +kernel
example : 665211400000 + 1000000000 = 666211400000 ∧ 909200000 + 1000000000 = 1909200000 := by decide +kernel
example : 909200000 + 1557800000 + 340400000 + 1000000000 = 3807400000 := by decide +kernel
example : withinCredit .first 309898499999 1 ∧ ¬ withinCredit .first 309898499999 2 := by decide +kernel
example : withinCredit .third 350958099999 1 ∧ ¬ withinCredit .third 350958099999 2 := by decide +kernel
example : ¬ withinCredit .second 0 1 := by decide +kernel
example : yearEnd.weekday.toOrdinal.val = 4 := by decide +kernel
example : borrowing .first (assent Budget.first.act) yearEnd (some yearEnd) .established .established .established 0 100 1 101 = .established := by decide +kernel
example : borrowing .first ((assent Budget.first.act).addDays (-1)) yearEnd (some yearEnd) .established .established .established 0 100 1 101 = .ruledOut := by decide +kernel
example : borrowing .first yearEnd (assent Budget.first.act) (some yearEnd) .established .established .established 0 100 1 101 = .ruledOut := by decide +kernel
example : borrowing .first (assent Budget.first.act) (yearEnd.addDays 1) (some yearEnd) .established .established .established 0 100 1 101 = .ruledOut := by decide +kernel
example : borrowing .third (assent Budget.third.act) yearEnd (some yearEnd) .established .established .established 0 100 1 101 = .established := by decide +kernel
example : borrowing .third ((assent Budget.third.act).addDays (-1)) yearEnd (some yearEnd) .established .established .established 0 100 1 101 = .ruledOut := by decide +kernel
example : borrowing .third yearEnd (assent Budget.third.act) (some yearEnd) .established .established .established 0 100 1 101 = .ruledOut := by decide +kernel
example : borrowing .third (assent Budget.third.act) (yearEnd.addDays 1) (some yearEnd) .established .established .established 0 100 1 101 = .ruledOut := by decide +kernel
example : borrowing .first (assent .revision) yearEnd (some yearEnd) .established .unverified .established 0 100 1 101 = .unverified := by decide +kernel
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
