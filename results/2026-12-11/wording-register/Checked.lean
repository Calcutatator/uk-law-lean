import UKLaw.Interpretation.Commencement

namespace WordingRegister
open UKLaw UKLaw.Interpretation

def sites : List (String × Nat × String) := [
  ("uksi/2022/1396/schedule/13/paragraph/19", 1, "initial"),
  ("asc/2023/3/section/50", 1, "initial"),
  ("nisi/2003/431/article/21", 1, "initial"),
  ("uksi/2024/597/article/2", 1, "initial"),
  ("uksi/2024/436/schedule/10/paragraph/106", 1, "initial"),
  ("uksi/2025/1054/schedule/2/paragraph/18", 1, "initial"),
  ("ukpga/2025/8/schedule/4/paragraph/72", 1, "initial"),
  ("ukpga/2023/30/section/214", 1, "initial"),
  ("ukpga/2023/30/section/220", 1, "initial"),
  ("ukpga/2023/30/section/225", 1, "initial"),
  ("ukpga/2022/7/schedule/3", 1, "initial"),
  ("uksi/2025/462/schedule/1", 1, "initial"),
  ("uksi/2025/462/schedule/1", 2, "initial"),
  ("uksi/2024/457/article/4", 1, "initial"),
  ("uksi/2025/462/schedule/2/paragraph/20", 1, "initial"),
  ("nisr/2016/49/regulation/20/3/e", 1, "followUp"),
  ("ukpga/1993/11/schedule/1A/paragraph/4/4", 1, "followUp"),
  ("ukpga/1993/11/schedule/1A/paragraph/4/5", 1, "followUp"),
  ("ukpga/1993/11/schedule/1A/paragraph/4/5", 2, "followUp"),
  ("ukpga/2022/15/section/44/1/c", 1, "followUp"),
  ("ukpga/2004/20/section/170/1", 1, "followUp"),
  ("ukpga/2013/3/section/7/7/e/ii", 1, "followUp"),
  ("uksi/2014/1641/article/2/1/c", 1, "followUp"),
  ("ssi/2026/339/schedule/paragraph/1", 1, "followUp"),
  ("wsi/2018/1302/schedule/2", 1, "followUp"),
  ("wsi/2018/1301/regulation/5/3/b", 1, "followUp"),
  ("anaw/2016/1/schedule/12/paragraph/2/6/a/welsh", 1, "followUp"),
  ("anaw/2016/1/schedule/12/paragraph/2A/1/welsh", 1, "followUp"),
  ("anaw/2016/1/schedule/12/paragraph/25C/welsh", 1, "followUp"),
  ("ukpga/1999/31/section/9/1", 1, "followUp"),
  ("ukpga/2023/52/section/334/3", 1, "followUp"),
  ("uksi/2024/716/schedule/section53", 1, "followUp"),
  ("nisr/2025/97/article/11", 1, "roadOrders"),
  ("nisr/2025/97/article/12/1", 1, "roadOrders"),
  ("nisr/2025/97/article/12/2", 1, "roadOrders"),
  ("nisr/2025/97/article/12/3", 1, "roadOrders"),
  ("nisr/2025/97/article/5(1)(d)(vi)", 1, "roadOrders"),
  ("nisr/2026/142/article/15(1)(d)(vi)", 1, "roadOrders"),
  ("ukpga/2014/14/section/150/4", 1, "societies"),
  ("ukpga/2014/26/section/18/5", 1, "exercisedPower"),
  ("anaw/2013/3/schedule/3/paragraph/13/3", 1, "welshSaving"),
  ("anaw/2013/5/section/15/3/a", 1, "welshConsent"),
  ("anaw/2013/5/section/15/3/c", 1, "welshConsent"),
  ("asp/2011/9/section/116/1", 1, "scottishAppointment"),
  ("uksi/2012/1087/article/1/2", 1, "educationTitle"),
  ("asp/2010/3/section/14/4", 1, "duplicateLabels2010"),
  ("ukpga/2010/29/section/1/2", 1, "duplicateLabels2010"),
  ("ukpga/2010/4/section/269ZY/9", 1, "duplicateLabels2010"),
  ("ukpga/2009/1/section/26/3", 1, "duplicateLabels2009"),
  ("nia/2009/1/schedule/6/paragraph/3", 1, "duplicateLabels2009"),
  ("ukpga/2010/28/schedule/2/paragraph/32", 1, "spentInsertion"),
  ("nisr/2025/23/schedule/1/paragraph/2/3/c", 1, "historicalPaymentWindow"),
  ("nia/2009/4/section/15/1", 1, "orderReference"),
  ("nia/2009/4/section/15/3", 1, "orderReference"),
  ("ukpga/2009/10/section/103/3/e", 1, "generalOrder"),
  ("ukpga/2022/3/schedule/10/paragraph/37", 1, "closedTaxPeriod"),
  ("ukpga/2009/20/section/67/4", 1, "indefiniteArticle"),
  ("ukpga/2025/8/schedule/4/paragraph/52/3", 1, "filingDeadline"),
  ("ukpga/2016/24/section/6/9", 1, "savingsIncome"),
  ("ukpga/2021/26/section/126/8", 1, "financialNotices"),
  ("ukpga/2017/32/schedule/17/paragraph/57", 1, "marketingContact"),
  ("ukpga/2024/13/section/116/6/a", 1, "digitalMarketsTitle"),
  ("ukpga/2024/13/section/317", 1, "digitalMarketsTitle"),
  ("uksi/2023/1382/regulation/15/2", 1, "financialServicesReference")
]

def addresses := sites.map (fun p => (p.1, p.2.1))
set_option maxHeartbeats 0
example : addresses.Nodup := by decide +kernel
example : sites.length = 64 := by decide +kernel
example : addresses[61]? = some ("ukpga/2024/13/section/116/6/a", 1) := by decide +kernel
example : addresses[62]? = some ("ukpga/2024/13/section/317", 1) := by decide +kernel
example : addresses[63]? = some ("uksi/2023/1382/regulation/15/2", 1) := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "initial")).length = 15 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "followUp")).length = 17 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "roadOrders")).length = 6 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "societies")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "exercisedPower")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "welshSaving")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "welshConsent")).length = 2 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "scottishAppointment")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "educationTitle")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "duplicateLabels2010")).length = 3 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "duplicateLabels2009")).length = 2 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "spentInsertion")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "historicalPaymentWindow")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "orderReference")).length = 2 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "generalOrder")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "closedTaxPeriod")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "indefiniteArticle")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "filingDeadline")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "savingsIncome")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "financialNotices")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "marketingContact")).length = 1 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "digitalMarketsTitle")).length = 2 := by decide +kernel
example : (sites.filter (fun p => p.2.2 == "financialServicesReference")).length = 1 := by decide +kernel
def instrument : Nat → List Char → List Char
  | _, [] => []
  | 0, '/' :: _ => []
  | n+1, '/' :: cs => '/' :: instrument n cs
  | n, c :: cs => c :: instrument n cs
example : (addresses.map (fun p => instrument 2 p.1.toList)).eraseDups.length = 48 := by decide +kernel
-- Section 116 excludes itself. Assume the Scottish regime applies without displacement.
example : commencementFor .scottishParliamentAct .established (some ⟨2011, 4, 12, by decide +kernel⟩) .noProvision =
  .established (.beginningOfDay ⟨2011, 4, 13, by decide +kernel⟩) := by decide +kernel
-- Reviewed premise for Finance Act 2014 s.18(5) alone. The 2015 order covers (2)–(4).
example : commencement1978 .parliamentAct (some ⟨2014, 7, 17, by decide +kernel⟩) .noProvision =
  .established (.beginningOfDay ⟨2014, 7, 17, by decide +kernel⟩) := by decide +kernel
end WordingRegister
