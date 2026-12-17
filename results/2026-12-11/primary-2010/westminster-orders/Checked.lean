import UKLaw.Legislation.WestminsterOrders2010

open UKLaw.Legislation.WestminsterOrders2010

-- uksi/2016/550/article/2 → whole
example : project .remainder (some ⟨2016, 8, 1, by decide +kernel⟩) = .byDay ⟨2016, 8, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/3019/article/2 → schedule/17
example : project .qualified (some ⟨2011, 1, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/975/article/2/1 → schedule/10/paragraph/1, schedule/10/paragraph/2, schedule/10/paragraph/3, schedule/10/paragraph/4, schedule/10/paragraph/5, schedule/10/paragraph/6, schedule/10/paragraph/7, schedule/10/paragraph/8, schedule/10/paragraph/9
example : project .whole (some ⟨2011, 4, 6, by decide +kernel⟩) = .firstDay ⟨2011, 4, 6, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/975/article/2/2 → schedule/10/paragraph/10, schedule/10/paragraph/11, schedule/10/paragraph/12, schedule/10/paragraph/13, schedule/10/paragraph/14
example : project .qualified (some ⟨2011, 4, 6, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/736/article/3 → schedule/6/paragraph/8
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/4 → schedule/6/paragraph/9
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/5 → schedule/6/paragraph/10
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/6 → schedule/6/paragraph/11
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/7 → schedule/6/paragraph/12
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/8 → schedule/6/paragraph/13/2
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/9 → schedule/6/paragraph/13/3, schedule/6/paragraph/13/4, schedule/6/paragraph/13/5
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/10 → schedule/6/paragraph/15/2
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/11 → schedule/6/paragraph/15/3
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/12 → schedule/6/paragraph/16
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/13 → schedule/6/paragraph/17
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/14 → schedule/6/paragraph/18, schedule/6/paragraph/19, schedule/6/paragraph/20
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/15 → schedule/6/paragraph/21
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/16 → schedule/6/paragraph/22
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/17 → schedule/6/paragraph/23
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/18 → schedule/6/paragraph/23/6
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/19 → schedule/6/paragraph/24
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/20 → schedule/6/paragraph/26
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/21 → schedule/6/paragraph/27
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2012/736/article/22 → schedule/6/paragraph/28
example : project .qualified none = .withheld := by decide +kernel
-- uksi/2010/1726/article/2 → section/1, section/2
example : project .whole (some ⟨2010, 7, 5, by decide +kernel⟩) = .firstDay ⟨2010, 7, 5, by decide +kernel⟩ := by decide +kernel
-- nisr/2021/135/article/2 → section/13
example : project .qualified (some ⟨2021, 6, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/2989/article/2/a → section/37
example : project .whole (some ⟨2011, 1, 31, by decide +kernel⟩) = .firstDay ⟨2011, 1, 31, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2989/article/2/b → section/38
example : project .whole (some ⟨2011, 1, 31, by decide +kernel⟩) = .firstDay ⟨2011, 1, 31, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/144/article/2 → section/46
example : project .whole (some ⟨2011, 2, 10, by decide +kernel⟩) = .firstDay ⟨2011, 2, 10, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/3016/article/2/a → section/34
example : project .whole (some ⟨2012, 1, 9, by decide +kernel⟩) = .firstDay ⟨2012, 1, 9, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/3016/article/2/b → section/35
example : project .whole (some ⟨2012, 1, 9, by decide +kernel⟩) = .firstDay ⟨2012, 1, 9, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/3016/article/2/c → section/36
example : project .whole (some ⟨2012, 1, 9, by decide +kernel⟩) = .firstDay ⟨2012, 1, 9, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/3016/article/2/d → section/39
example : project .whole (some ⟨2012, 1, 9, by decide +kernel⟩) = .firstDay ⟨2012, 1, 9, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/414/article/2/a → section/1
example : project .whole (some ⟨2011, 3, 7, by decide +kernel⟩) = .firstDay ⟨2011, 3, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/414/article/2/b → section/2, section/3, section/4, section/5
example : project .whole (some ⟨2011, 3, 7, by decide +kernel⟩) = .firstDay ⟨2011, 3, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/414/article/2/c → section/6/1
example : project .whole (some ⟨2011, 3, 7, by decide +kernel⟩) = .firstDay ⟨2011, 3, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/414/article/2/d → section/6/2
example : project .qualified (some ⟨2011, 3, 7, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/414/article/2/e → section/6/3, section/6/4
example : project .whole (some ⟨2011, 3, 7, by decide +kernel⟩) = .firstDay ⟨2011, 3, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/414/article/2/f → section/7
example : project .whole (some ⟨2011, 3, 7, by decide +kernel⟩) = .firstDay ⟨2011, 3, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1615/article/2 → section/24, section/25, section/26, section/27, section/28, section/29, section/30
example : project .qualified (some ⟨2012, 6, 30, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/584/article/2 → section/45
example : project .whole (some ⟨2012, 3, 26, by decide +kernel⟩) = .firstDay ⟨2012, 3, 26, by decide +kernel⟩ := by decide +kernel
-- uksi/2014/478/article/2/a → section/24, section/25, section/26, section/27, section/28, section/29, section/30
example : project .remainder (some ⟨2014, 3, 8, by decide +kernel⟩) = .byDay ⟨2014, 3, 8, by decide +kernel⟩ := by decide +kernel
-- uksi/2014/478/article/2/b → section/31
example : project .whole (some ⟨2014, 3, 8, by decide +kernel⟩) = .firstDay ⟨2014, 3, 8, by decide +kernel⟩ := by decide +kernel
-- uksi/2021/621/article/2 → section/13
example : project .qualified (some ⟨2021, 6, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1705/article/2 → section/1, section/2, section/3
example : project .qualified (some ⟨2010, 6, 30, by decide +kernel⟩) = .withheld := by decide +kernel
example : (⟨2010, 6, 29, by decide +kernel⟩ : Std.Time.PlainDate).addDays 1 = ⟨2010, 6, 30, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1705/article/2 → section/1, section/2, section/3
example : project .remainder (some ⟨2010, 10, 1, by decide +kernel⟩) = .byDay ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1418/article/2 → whole
example : project .remainder (some ⟨2011, 7, 1, by decide +kernel⟩) = .byDay ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1170/article/2/a → section/29
example : project .qualified (some ⟨2011, 6, 22, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/1170/article/2/b → schedule/2
example : project .qualified (some ⟨2011, 6, 22, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/1170/article/2/c → section/45
example : project .qualified (some ⟨2011, 6, 22, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/1164/article/2/a → section/41/1
example : project .whole (some ⟨2012, 5, 1, by decide +kernel⟩) = .firstDay ⟨2012, 5, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1164/article/2/b → schedule/1/paragraph/2, schedule/1/paragraph/3, schedule/1/paragraph/4, schedule/1/paragraph/6, schedule/1/paragraph/7, schedule/1/paragraph/8, schedule/1/paragraph/9, schedule/1/paragraph/10/2
example : project .whole (some ⟨2012, 5, 1, by decide +kernel⟩) = .firstDay ⟨2012, 5, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1164/article/2/b → section/41/2
example : project .qualified (some ⟨2012, 5, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/1164/article/2/c → section/45, schedule/2
example : project .qualified (some ⟨2012, 5, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/1766/article/2/a → section/40/2, section/40/3, section/40/5, section/40/6
example : project .whole (some ⟨2012, 7, 30, by decide +kernel⟩) = .firstDay ⟨2012, 7, 30, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1766/article/2/b → section/45, schedule/2
example : project .qualified (some ⟨2012, 7, 30, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2014/1659/article/2 → section/43
example : project .whole (some ⟨2014, 6, 30, by decide +kernel⟩) = .firstDay ⟨2014, 6, 30, by decide +kernel⟩ := by decide +kernel
-- uksi/2014/1659/article/2 → section/45, schedule/2
example : project .qualified (some ⟨2014, 6, 30, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2023/792/article/2 → section/19
example : project .qualified (some ⟨2023, 7, 17, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2023/792/article/3/a → section/19
example : project .remainder (some ⟨2024, 4, 6, by decide +kernel⟩) = .byDay ⟨2024, 4, 6, by decide +kernel⟩ := by decide +kernel
-- uksi/2023/792/article/3/b → section/20
example : project .whole (some ⟨2024, 4, 6, by decide +kernel⟩) = .firstDay ⟨2024, 4, 6, by decide +kernel⟩ := by decide +kernel
-- uksi/2023/792/article/3/c → section/21
example : project .whole (some ⟨2024, 4, 6, by decide +kernel⟩) = .firstDay ⟨2024, 4, 6, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/a → section/26
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/b → section/38
example : project .qualified (some ⟨2010, 4, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1277/article/2/c → schedule/3
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/d/i → schedule/5/paragraph/1
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/d/ii → schedule/5/paragraph/2/b
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/d/iii → schedule/5/paragraph/4/1, schedule/5/paragraph/4/2/a
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/d/iv → schedule/5/paragraph/5/1, schedule/5/paragraph/5/3
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/d/v → schedule/5/paragraph/7/1
example : project .whole (some ⟨2010, 4, 19, by decide +kernel⟩) = .firstDay ⟨2010, 4, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/2/d/v → schedule/5/paragraph/7/4/d
example : project .qualified (some ⟨2010, 4, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1277/article/3/a → section/27
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/b → section/28/1, section/28/2, section/28/3
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/c → section/30
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/d → section/31/6
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/e → section/32
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/f → section/36
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/g → section/37
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/h → section/38
example : project .qualified (some ⟨2010, 5, 7, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1277/article/3/i/i → schedule/5/paragraph/2/a
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/i/ii → schedule/5/paragraph/3
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/i/iii → schedule/5/paragraph/4/2/b
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/i/iv → schedule/5/paragraph/5/2
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/i/v → schedule/5/paragraph/6
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1277/article/3/i/vi → schedule/5/paragraph/7/2, schedule/5/paragraph/7/3/c, schedule/5/paragraph/7/4/c
example : project .whole (some ⟨2010, 5, 7, by decide +kernel⟩) = .firstDay ⟨2010, 5, 7, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/a → section/28/4
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/b → section/31/1, section/31/2, section/31/3, section/31/4, section/31/5
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/c → section/33
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/d → section/34
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/e → section/35
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/f → section/38
example : project .qualified (some ⟨2010, 7, 27, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1931/article/3/g → schedule/4
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/h/i → schedule/5/paragraph/4/3
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/h/ii → schedule/5/paragraph/7/3/b, schedule/5/paragraph/7/4/b, schedule/5/paragraph/7/5
example : project .whole (some ⟨2010, 7, 27, by decide +kernel⟩) = .firstDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1931/article/3/h/ii → schedule/5/paragraph/7/4/d
example : project .remainder (some ⟨2010, 7, 27, by decide +kernel⟩) = .byDay ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2703/article/2/a → section/1, section/2, section/3, section/4, section/5, section/6, section/7, section/8, section/9, section/10, section/11, section/12, section/13, section/14, section/15, section/16, section/17, section/18, section/19
example : project .whole (some ⟨2010, 11, 11, by decide +kernel⟩) = .firstDay ⟨2010, 11, 11, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2703/article/2/a → schedule/1, schedule/2
example : project .whole (some ⟨2010, 11, 11, by decide +kernel⟩) = .firstDay ⟨2010, 11, 11, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2703/article/2/b → section/20, section/21, section/22, section/23, section/24, section/25
example : project .whole (some ⟨2010, 11, 11, by decide +kernel⟩) = .firstDay ⟨2010, 11, 11, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2703/article/2/c → section/43, section/44
example : project .whole (some ⟨2010, 11, 11, by decide +kernel⟩) = .firstDay ⟨2010, 11, 11, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1274/article/2/a → section/29
example : project .whole (some ⟨2011, 5, 24, by decide +kernel⟩) = .firstDay ⟨2011, 5, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1274/article/2/b → section/38, schedule/5
example : project .remainder (some ⟨2011, 5, 24, by decide +kernel⟩) = .byDay ⟨2011, 5, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1274/article/2/c → section/39
example : project .whole (some ⟨2011, 5, 24, by decide +kernel⟩) = .firstDay ⟨2011, 5, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/a → section/40
example : project .qualified (some ⟨2011, 10, 24, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/2485/article/2/2/b/i → schedule/6/paragraph/1, schedule/6/paragraph/2, schedule/6/paragraph/3, schedule/6/paragraph/4, schedule/6/paragraph/5, schedule/6/paragraph/6, schedule/6/paragraph/7, schedule/6/paragraph/8, schedule/6/paragraph/9, schedule/6/paragraph/10, schedule/6/paragraph/11, schedule/6/paragraph/12, schedule/6/paragraph/13, schedule/6/paragraph/14, schedule/6/paragraph/15, schedule/6/paragraph/16, schedule/6/paragraph/17, schedule/6/paragraph/18, schedule/6/paragraph/19, schedule/6/paragraph/20, schedule/6/paragraph/21, schedule/6/paragraph/22
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/b/ii → schedule/6/paragraph/23, schedule/6/paragraph/24, schedule/6/paragraph/25, schedule/6/paragraph/26, schedule/6/paragraph/27, schedule/6/paragraph/28, schedule/6/paragraph/29, schedule/6/paragraph/30, schedule/6/paragraph/31, schedule/6/paragraph/32, schedule/6/paragraph/33, schedule/6/paragraph/34
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/c/i → schedule/6/paragraph/35/1, schedule/6/paragraph/35/2
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/c/ii → schedule/6/paragraph/36, schedule/6/paragraph/37, schedule/6/paragraph/42, schedule/6/paragraph/43, schedule/6/paragraph/44, schedule/6/paragraph/45, schedule/6/paragraph/46
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/c/iii → schedule/6/paragraph/47/1
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/c/iv → schedule/6/paragraph/47/2
example : project .qualified (some ⟨2011, 10, 24, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/2485/article/2/2/c/v → schedule/6/paragraph/47/3
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2485/article/2/2/c/vi → schedule/6/paragraph/48, schedule/6/paragraph/49, schedule/6/paragraph/50
example : project .whole (some ⟨2011, 10, 24, by decide +kernel⟩) = .firstDay ⟨2011, 10, 24, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/46/article/3/a → section/46/1
example : project .qualified (some ⟨2011, 1, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/46/article/3/b/i → schedule/7/paragraph/1, schedule/7/paragraph/2, schedule/7/paragraph/3
example : project .whole (some ⟨2011, 1, 19, by decide +kernel⟩) = .firstDay ⟨2011, 1, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/46/article/3/b/ii → schedule/7/paragraph/5/b
example : project .qualified (some ⟨2011, 1, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/46/article/3/b/iii → schedule/7/paragraph/5/4
example : project .qualified (some ⟨2011, 1, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/46/article/3/b/iv → schedule/7/paragraph/6
example : project .qualified (some ⟨2011, 1, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/3001/article/2/a → section/45/2, section/45/3, section/45/4, section/45/5
example : project .whole (some ⟨2012, 11, 30, by decide +kernel⟩) = .firstDay ⟨2012, 11, 30, by decide +kernel⟩ := by decide +kernel
example : (⟨2012, 11, 29, by decide +kernel⟩ : Std.Time.PlainDate).addDays 1 = ⟨2012, 11, 30, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/3001/article/2/b → section/46/2, section/46/3, section/46/4, section/46/5
example : project .whole (some ⟨2012, 11, 30, by decide +kernel⟩) = .firstDay ⟨2012, 11, 30, by decide +kernel⟩ := by decide +kernel
example : (⟨2012, 11, 29, by decide +kernel⟩ : Std.Time.PlainDate).addDays 1 = ⟨2012, 11, 30, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/3001/article/3/1/a → section/45/1
example : project .qualified (some ⟨2013, 1, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2012/3001/article/3/1/b → section/46/1, schedule/7
example : project .remainder (some ⟨2013, 1, 1, by decide +kernel⟩) = .byDay ⟨2013, 1, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/2826/article/2/a → section/40
example : project .remainder (some ⟨2013, 11, 1, by decide +kernel⟩) = .byDay ⟨2013, 11, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/2826/article/2/b/i → schedule/6/paragraph/35/3
example : project .whole (some ⟨2013, 11, 1, by decide +kernel⟩) = .firstDay ⟨2013, 11, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/2826/article/2/b/ii → schedule/6/paragraph/38, schedule/6/paragraph/39, schedule/6/paragraph/40, schedule/6/paragraph/41
example : project .whole (some ⟨2013, 11, 1, by decide +kernel⟩) = .firstDay ⟨2013, 11, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/2826/article/2/b/iii → schedule/6/paragraph/47/2
example : project .remainder (some ⟨2013, 11, 1, by decide +kernel⟩) = .byDay ⟨2013, 11, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2014/3245/article/2 → section/45/1
example : project .remainder (some ⟨2015, 1, 1, by decide +kernel⟩) = .byDay ⟨2015, 1, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1817/article/2 → section/5, section/6, schedule/3/paragraph/2
example : project .whole (some ⟨2010, 7, 19, by decide +kernel⟩) = .firstDay ⟨2010, 7, 19, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1817/article/2 → section/25
example : project .qualified (some ⟨2010, 7, 19, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1817/article/3 → section/1, section/2
example : project .whole (some ⟨2010, 9, 1, by decide +kernel⟩) = .firstDay ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1817/article/4 → section/4/2, section/4/3, section/4/4
example : project .whole (some ⟨2011, 4, 1, by decide +kernel⟩) = .firstDay ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1100/article/2 → section/3
example : project .whole (some ⟨2011, 9, 1, by decide +kernel⟩) = .firstDay ⟨2011, 9, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/1573/article/2 → section/10
example : project .whole (some ⟨2013, 7, 3, by decide +kernel⟩) = .firstDay ⟨2013, 7, 3, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/668/article/2 → section/8
example : project .whole (some ⟨2013, 4, 15, by decide +kernel⟩) = .firstDay ⟨2013, 4, 15, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1841/article/2/a → section/18, section/19, section/20, section/21, section/22, section/23
example : project .whole (some ⟨2012, 7, 16, by decide +kernel⟩) = .firstDay ⟨2012, 7, 16, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1841/article/2/b → schedule/paragraph/7, schedule/paragraph/8
example : project .whole (some ⟨2012, 7, 16, by decide +kernel⟩) = .firstDay ⟨2012, 7, 16, by decide +kernel⟩ := by decide +kernel
-- uksi/2012/1841/article/2/b → section/35, schedule/paragraph/5
example : project .qualified (some ⟨2012, 7, 16, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/2480/article/2/a → section/2/2, section/2/3, section/2/4
example : project .whole (some ⟨2010, 10, 12, by decide +kernel⟩) = .firstDay ⟨2010, 10, 12, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2480/article/2/b → section/13
example : project .whole (some ⟨2010, 10, 12, by decide +kernel⟩) = .firstDay ⟨2010, 10, 12, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2480/article/2/c → section/14
example : project .whole (some ⟨2010, 10, 12, by decide +kernel⟩) = .firstDay ⟨2010, 10, 12, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2480/article/2/d → section/17
example : project .whole (some ⟨2010, 10, 12, by decide +kernel⟩) = .firstDay ⟨2010, 10, 12, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2480/article/2/e → section/24/1, section/24/2
example : project .qualified (some ⟨2010, 10, 12, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/2480/article/2/f → schedule/2/paragraph/21, schedule/2/paragraph/23, schedule/2/paragraph/24/3, schedule/2/paragraph/33/2
example : project .whole (some ⟨2010, 10, 12, by decide +kernel⟩) = .firstDay ⟨2010, 10, 12, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/2480/article/3 → schedule/1
example : project .qualified (some ⟨2011, 4, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1937/article/2 → section/1, section/2/1, section/2/2, section/2/3, section/2/4, section/3, section/4, section/5, section/6, section/8, section/9, section/10, section/11, section/12/1, section/12/2, section/12/3, section/13, schedule/1, schedule/2/paragraph/1, schedule/2/paragraph/2, schedule/2/paragraph/3, schedule/2/paragraph/4, schedule/2/paragraph/5, schedule/2/paragraph/6, schedule/2/paragraph/7, schedule/2/paragraph/8, schedule/2/paragraph/9, schedule/2/paragraph/11, schedule/2/paragraph/12, schedule/2/paragraph/13, schedule/2/paragraph/14, schedule/2/paragraph/15, schedule/2/paragraph/16, schedule/2/paragraph/17, schedule/2/paragraph/18, schedule/2/paragraph/19, schedule/2/paragraph/20, schedule/2/paragraph/21, schedule/2/paragraph/22, schedule/2/paragraph/23, schedule/2/paragraph/24, schedule/2/paragraph/25, schedule/2/paragraph/26
example : project .whole (some ⟨2010, 7, 29, by decide +kernel⟩) = .firstDay ⟨2010, 7, 29, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1937/article/2 → section/14
example : project .qualified (some ⟨2010, 7, 29, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1937/article/3 → section/2/5, section/2/6, section/7
example : project .whole (some ⟨2010, 9, 1, by decide +kernel⟩) = .firstDay ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2010/1937/article/3 → section/14, schedule/2/paragraph/10
example : project .qualified (some ⟨2010, 9, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1937/article/4 → section/12/4
example : project .removed (some ⟨2011, 1, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2010/1937/article/4 → section/14, schedule/2
example : project .remainder (some ⟨2011, 1, 1, by decide +kernel⟩) = .byDay ⟨2011, 1, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/1149/article/2 → section/12/4
example : project .whole (some ⟨2011, 8, 1, by decide +kernel⟩) = .firstDay ⟨2011, 8, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/132/article/2/a → schedule/11/paragraph/2/3, schedule/11/paragraph/2/5, schedule/11/paragraph/2/6, schedule/11/paragraph/2/12
example : project .whole (some ⟨2011, 1, 25, by decide +kernel⟩) = .firstDay ⟨2011, 1, 25, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/132/article/2/b → schedule/11/paragraph/4, schedule/11/paragraph/6
example : project .whole (some ⟨2011, 1, 25, by decide +kernel⟩) = .firstDay ⟨2011, 1, 25, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/132/article/3 → schedule/11/paragraph/10
example : project .qualified (some ⟨2011, 1, 25, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/2391/article/2/a → schedule/10/paragraph/1, schedule/10/paragraph/5, schedule/10/paragraph/6, schedule/10/paragraph/10
example : project .qualified (some ⟨2011, 10, 6, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/703/article/2 → schedule/10/paragraph/1, schedule/10/paragraph/4, schedule/10/paragraph/10
example : project .qualified (some ⟨2011, 4, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/703/article/2 → schedule/10/paragraph/1, schedule/10/paragraph/4, schedule/10/paragraph/10
example : project .qualified (some ⟨2011, 4, 6, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/703/article/3 → schedule/11/paragraph/1, schedule/11/paragraph/9
example : project .qualified (some ⟨2011, 4, 6, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/777/article/2 → schedule/13
example : project .qualified (some ⟨2011, 4, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2022/1277/regulation/2/2/c → schedule/9/paragraph/1, schedule/9/paragraph/5
example : project .whole (some ⟨2023, 1, 1, by decide +kernel⟩) = .firstDay ⟨2023, 1, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2022/1277/regulation/2/2/d → schedule/9/paragraph/4, schedule/9/paragraph/12
example : project .qualified (some ⟨2023, 1, 1, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/2835/article/2/a → section/51
example : project .whole (some ⟨2012, 3, 31, by decide +kernel⟩) = .firstDay ⟨2012, 3, 31, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2835/article/2/b → section/52
example : project .qualified (some ⟨2012, 3, 31, by decide +kernel⟩) = .withheld := by decide +kernel
-- uksi/2011/2835/article/2/c → schedule/1/paragraph/11
example : project .whole (some ⟨2012, 3, 31, by decide +kernel⟩) = .firstDay ⟨2012, 3, 31, by decide +kernel⟩ := by decide +kernel
-- uksi/2011/2835/article/2/d → schedule/2/part/2
example : project .remainder (some ⟨2012, 3, 31, by decide +kernel⟩) = .byDay ⟨2012, 3, 31, by decide +kernel⟩ := by decide +kernel
-- uksi/2013/2936/article/2 → section/4, section/5, section/6, section/7
example : project .whole (some ⟨2013, 12, 1, by decide +kernel⟩) = .firstDay ⟨2013, 12, 1, by decide +kernel⟩ := by decide +kernel
-- uksi/2014/183/article/2 → section/3
example : project .whole (some ⟨2014, 4, 6, by decide +kernel⟩) = .firstDay ⟨2014, 4, 6, by decide +kernel⟩ := by decide +kernel
-- uksi/2014/183/article/3 → section/1
example : project .whole (some ⟨2014, 8, 1, by decide +kernel⟩) = .firstDay ⟨2014, 8, 1, by decide +kernel⟩ := by decide +kernel

-- Boundaries in the reviewed articles
example : academy ⟨2010, 12, 22, by decide +kernel⟩ = (.revokedBeforeStart, .scheduled) := by decide +kernel
example : academy ⟨2011, 1, 1, by decide +kernel⟩ = (.revokedBeforeStart, .scheduled) := by decide +kernel
example : academy ⟨2011, 7, 31, by decide +kernel⟩ = (.revokedBeforeStart, .scheduled) := by decide +kernel
example : academy ⟨2011, 8, 1, by decide +kernel⟩ = (.revokedBeforeStart, .commencedByDay) := by decide +kernel
example : earlierFOI (some ⟨2011, 1, 18, by decide +kernel⟩) = .established := by decide +kernel
example : earlierFOI (some ⟨2011, 1, 19, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : warningSaved (some ⟨2010, 10, 11, by decide +kernel⟩) = .established := by decide +kernel
example : warningSaved (some ⟨2010, 10, 12, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : construction .established (some ⟨2011, 10, 19, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : construction .established (some ⟨2011, 10, 20, by decide +kernel⟩) = .established := by decide +kernel
example : construction .unverified (some ⟨2011, 10, 20, by decide +kernel⟩) = .unverified := by decide +kernel
example : earlierFOI none = .unverified := by decide +kernel
example : warningSaved none = .unverified := by decide +kernel
example : construction .established none = .unverified := by decide +kernel
example : registry .unverified = none := by decide +kernel
example : mustConsult .established .unverified = .unverified := by decide +kernel
example : mustConsult .established .established = .established := by decide +kernel
example : registry .established = some ⟨2023, 7, 17, by decide +kernel⟩ := by decide +kernel
example : registry .ruledOut = some ⟨2024, 4, 6, by decide +kernel⟩ := by decide +kernel
