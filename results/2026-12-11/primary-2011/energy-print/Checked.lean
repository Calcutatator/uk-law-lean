import Std.Time
open Std.Time

private def made : PlainDate := ⟨2012, 3, 20, by decide +kernel⟩
private def recorded : PlainDate := ⟨2012, 3, 21, by decide +kernel⟩
example : made.addDays 1 = recorded := by decide +kernel

-- A strict location test for the Part and the section named together.
-- It does not decide the legal effect of an erroneous Part number.
private def enacted_parent2 : List String := ["79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103"]
private def enacted_parent3 : List String := ["104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114"]
example : "108" ∉ enacted_parent2 := by decide +kernel
example : "108" ∈ enacted_parent3 := by decide +kernel
example : ["82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92"].all enacted_parent2.contains = true := by decide +kernel

private def dated_parent2 : List String := ["79", "80", "81", "82", "83", "84", "85", "86", "87", "87A", "87B", "88", "89", "89A", "89B", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103"]
private def dated_parent3 : List String := ["104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114"]
example : "108" ∉ dated_parent2 := by decide +kernel
example : "108" ∈ dated_parent3 := by decide +kernel
example : ["82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92"].all dated_parent2.contains = true := by decide +kernel
