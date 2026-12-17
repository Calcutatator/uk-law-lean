import Std.Time
open Std.Time

-- These are comparisons of extracted preamble fields, with the passage year optional.
private structure Reading where
  passed : Nat × Nat × Option Nat
  approval : PlainDate
  verb : String
  preposition : String
  deriving DecidableEq

private def english1 : Reading := ⟨(10, 11, some 2009), ⟨2010, 2, 10, by decide +kernel⟩, "approved", "in"⟩
private def welsh1 : Reading := ⟨(10, 11, none), ⟨2010, 2, 10, by decide +kernel⟩, "gymeradwywyd", "yn"⟩
private def datedEn1 : Reading := ⟨(10, 11, some 2009), ⟨2010, 2, 10, by decide +kernel⟩, "approved", "in"⟩
private def datedCy1 : Reading := ⟨(10, 11, none), ⟨2010, 2, 10, by decide +kernel⟩, "gymeradwywyd", "yn"⟩
private def printCy1 : Reading := ⟨(10, 11, none), ⟨2010, 2, 10, by decide +kernel⟩, "gymeradwywyd", "yn"⟩
private def printEn1 : Reading := ⟨(10, 11, some 2009), ⟨2010, 2, 10, by decide +kernel⟩, "approved", "in"⟩
private def welshOnly1 : Reading := ⟨(10, 11, none), ⟨2010, 2, 10, by decide +kernel⟩, "gymeradwywyd", "yn"⟩
private def metadata1 : PlainDate := ⟨2010, 2, 23, by decide +kernel⟩
example : english1 = datedEn1 := by decide +kernel
example : welsh1 = datedCy1 := by decide +kernel
example : english1 = printEn1 := by decide +kernel
example : printCy1 = welshOnly1 := by decide +kernel
example : english1.approval = welsh1.approval := by decide +kernel
example : metadata1 ≠ welsh1.approval := by decide +kernel

private def english7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "approved", "in"⟩
private def welsh7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "gymeradwywd", "an"⟩
private def datedEn7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "approved", "in"⟩
private def datedCy7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "gymeradwywd", "an"⟩
private def printCy7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "gymeradwywd", "yn"⟩
private def printEn7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "approved", "in"⟩
private def welshOnly7 : Reading := ⟨(2, 11, some 2010), ⟨2010, 12, 15, by decide +kernel⟩, "gymeradwywd", "yn"⟩
private def metadata7 : PlainDate := ⟨2010, 11, 2, by decide +kernel⟩
example : english7 = datedEn7 := by decide +kernel
example : welsh7 = datedCy7 := by decide +kernel
example : english7 = printEn7 := by decide +kernel
example : printCy7 = welshOnly7 := by decide +kernel
example : english7.approval = welsh7.approval := by decide +kernel
example : metadata7 ≠ welsh7.approval := by decide +kernel

example : printCy1 = welsh1 := by decide +kernel
example : welsh1.passed = (10, 11, none) ∧ english1.passed = (10, 11, some 2009) := by decide +kernel
example : welsh7.passed = english7.passed := by decide +kernel
example : printCy7.verb ≠ printCy1.verb := by decide +kernel
example : printCy7.preposition ≠ welsh7.preposition := by decide +kernel
example : { printCy7 with preposition := welsh7.preposition } = welsh7 := by decide +kernel
