import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def annualKeys : List String := ["523", "524", "525", "526", "527", "528", "529", "53", "530", "531", "532", "533", "534", "535", "536", "537", "538", "539", "54", "540", "541", "542", "543", "544", "545", "546", "547", "548", "549", "55", "550", "551", "552", "553", "554", "555", "556", "557", "558", "559", "56", "560", "561", "562", "563", "564", "565", "566", "567", "568", "569", "57", "570", "571", "572", "573", "574", "575", "576", "577", "578", "579", "58", "580", "581", "582", "583", "584", "585", "586", "587", "588", "589", "59", "590", "591", "592", "593", "594", "595", "596", "597", "598", "599", "6", "60", "600", "601", "602", "603", "604", "605", "606", "607", "608", "609", "61", "610", "611", "612", "613", "614", "615", "616", "617", "618", "619", "62", "620", "621", "622", "623", "624", "625", "626", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98"]
private def citedKeys : List String := ["523", "524", "53", "539", "54", "540", "542", "543", "556", "562", "564", "565", "573", "574", "578", "581", "584", "591", "603", "604", "605", "611", "615", "618", "619", "73", "74", "75", "76", "96", "98"]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true] := by decide +kernel
