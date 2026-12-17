# Starts read from commencement instrument clauses

[Resolutions](resolutions.jsonl.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean) · [Reader](../../../audit/order_clauses.py)

This review dates **89,932** open pairs at 45,003 addresses of 219 Acts. It gives 17,014 an exact whole start and 72,918 a date by which the whole provision had started. Each result rests on one of 623 clauses in 202 commencement instruments, read as made.

The legislation.gov.uk changes feed says which clause of which instrument started a provision. The feed is used only to find the clause. The date comes from the instrument's own words, and it is accepted only when all of these hold:

- the clause, with the words above it, brings provisions into force on one stated day, and that day is the feed's day;
- the Act is named in the clause, or the instrument defines the term it uses as this Act;
- the provision is in the list the clause gives, matched against the Act as enacted;
- once the day, the Act and the provision list are taken out, only ordinary commencing words remain, so a purpose, an exception, an area or a condition stops the reading;
- the annual review captured the instrument and found no later change to it;
- the address is in the Act as enacted, and the feed records no later or undated stage for it;
- where a clause excepts named provisions ("Part 3 except section 147"), the exceptions are matched in full and nothing excepted, inside an exception or containing one is dated;
- a stage the feed marks as completing the provision ("so far as not already in force") gives an upper bound only;
- where the feed points to the instrument's Schedule, the Schedule holds one table, the applying article is read in full, and a row with a stated purpose is passed over;
- an Act of Parliament that says nothing anywhere about its commencement starts on the day of Royal Assent (Interpretation Act 1978, section 4(b));
- where the feed records no stage at all, a clause of the Act's own commencement section starts the provision on a day fixed by reference to the passing of the Act or by date, and no other clause of that section names the same section or Schedule;
- the instrument does not confine its extent or application to other territories, or divide it between clauses;
- the Act's commencement section does not start the section or Schedule for a purpose, a function or an area only, and its extent section does not single out part of it.

A date is exact only when the clause does not say "so far as not already in force", the feed records no other stage on the address or its parts, and the Act's own commencement section has no wording that starts a provision for a purpose or to an extent. Otherwise the result is the date by which the whole provision had started. An instrument made by the Welsh or Scottish Ministers or a Northern Ireland department for a UK Act is read only for its own territory. Amending provisions are dated only where the [earlier check](../territory-reopenings/REPORT.md) verified the provision amended for the territory.

| Reading of an open pair | Pairs |
| --- | ---: |
| The feed is silent and no clause of the Act read here starts the provision | 211,726 |
| Read and dated | 89,932 |
| The feed records stages but no dated whole start | 61,814 |
| The feed entry does not point to one clause, or gives no territory | 41,740 |
| The address is not in the Act as enacted | 37,512 |
| Instrument not captured, or a later change to it is recorded | 29,455 |
| The clause is divided further | 19,890 |
| The clause has words this reader does not accept, such as a condition or an area | 18,996 |
| Amending provision whose amended provision is not verified for the territory | 17,826 |
| No single stated day | 17,488 |
| The list item says more than which provisions start | 17,047 |
| The instrument's own extent or application is divided or leaves out the territory | 15,961 |
| A provision named in the clause could not be matched to the Act as enacted | 15,155 |
| Another article of the instrument limits the clause relied on | 14,745 |
| The instrument also repeals, inserts or amends text, so the provision started may not be the one enacted | 10,910 |
| The clause excepts provisions that could not be matched | 10,651 |
| Clause not found in the instrument as made | 9,522 |
| The clause does not list the provision the feed names | 8,644 |
| The Act divides the provision's commencement or extent | 6,525 |
| The dated edition does not show the provision as text in force | 6,030 |
| The clause does not name the Act | 4,760 |
| A bracket limits what is commenced | 4,754 |
| The feed is silent and a clause of the Act's commencement section names provisions that could not be matched | 3,700 |
| The list item names no provision | 2,589 |
| The instrument does not define the Act it refers to as this Act | 2,196 |
| The article applying the table has further paragraphs or conditions | 1,198 |
| The table's columns could not be identified | 976 |
| The table has merged or uneven rows | 972 |
| The feed is silent and another clause of the Act also names the section or Schedule | 896 |
| No single row of the table starts the provision whole on the recorded day | 677 |
| The instrument does not have exactly one Schedule holding one table | 612 |
| The feed also records a later or undated stage | 302 |
| No words bringing a provision into force | 186 |
| The feed records whole starts on different days | 143 |
| No row of the table names a whole provision | 112 |
| The clause states a different day from the feed | 36 |
| Devolved instrument for a UK Act, other territory | 29 |
| The day read is after the review day or before the Act's year | 6 |

| Act (largest 15) | Pairs dated |
| --- | ---: |
| [anaw/2017/1](https://www.legislation.gov.uk/anaw/2017/1/enacted) | 6,118 |
| [anaw/2016/1](https://www.legislation.gov.uk/anaw/2016/1/enacted) | 5,492 |
| [ukpga/2014/14](https://www.legislation.gov.uk/ukpga/2014/14/enacted) | 4,994 |
| [ukpga/2016/2](https://www.legislation.gov.uk/ukpga/2016/2/enacted) | 3,865 |
| [asp/2016/21](https://www.legislation.gov.uk/asp/2016/21/enacted) | 3,724 |
| [ukpga/2022/23](https://www.legislation.gov.uk/ukpga/2022/23/enacted) | 3,464 |
| [ukpga/2015/36](https://www.legislation.gov.uk/ukpga/2015/36/enacted) | 3,160 |
| [ukpga/2014/23](https://www.legislation.gov.uk/ukpga/2014/23/enacted) | 2,506 |
| [ukpga/2020/22](https://www.legislation.gov.uk/ukpga/2020/22/enacted) | 2,454 |
| [ukpga/2020/12](https://www.legislation.gov.uk/ukpga/2020/12/enacted) | 2,082 |
| [asc/2023/3](https://www.legislation.gov.uk/asc/2023/3/enacted) | 1,794 |
| [ukpga/2016/20](https://www.legislation.gov.uk/ukpga/2016/20/enacted) | 1,760 |
| [ukpga/2022/5](https://www.legislation.gov.uk/ukpga/2022/5/enacted) | 1,596 |
| [anaw/2017/3](https://www.legislation.gov.uk/anaw/2017/3/enacted) | 1,532 |
| [anaw/2016/6](https://www.legislation.gov.uk/anaw/2016/6/enacted) | 1,466 |

Not read here: appointments set out in a table or Schedule to an instrument, clauses of Acts, clauses divided into parts, and any clause with a qualification. These are historical starts. They say nothing about later amendment, repeal or present force.
