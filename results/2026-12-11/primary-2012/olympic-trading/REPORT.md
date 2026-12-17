# Sunday Trading (London Olympic Games and Paralympic Games) Act 2012

**Eight Sundays in England and Wales** fell within the temporary suspension. They were 22 and 29 July, 5, 12, 19 and 26 August, and 2 and 9 September 2012.

| Date in 2012 | Legal significance |
| --- | --- |
| 1 May | Royal Assent and commencement under [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2012-05-01). The [Act as passed](https://www.legislation.gov.uk/ukpga/2012/12/enacted) has no separate commencement provision. |
| 1 May to 9 July | Window for qualifying worker notices under s.2(4). |
| 29 June to 14 September | Wider London Olympics period under [the 2006 Act s.1(3)(c)](https://www.legislation.gov.uk/ukpga/2006/12/section/1/2012-09-09). |
| 22 July to 9 September | Suspension under s.1(3), 50 days inclusive. |
| 10 September | Section 3(1) repealed sections 1 and 2 immediately after the suspension ended. [The dated edition](https://www.legislation.gov.uk/ukpga/2012/12/2012-09-10) confirms both repeals. Section 3 retains a transitional rule. |

The wider period begins four weeks before the Olympic opening on 27 July. [London City Hall](https://www.london.gov.uk/who-we-are/what-london-assembly-does/london-assembly-members/james-cleverly/gifts-hospitality) records the ceremony ticket on that date and [contemporary reporting](https://news.sky.com/story/olympics-opening-ceremony-lives-up-to-hype-10474591) confirms the event. The period ends with the fifth day after the [Paralympic closing on 9 September](https://www.paralympic.org/london-2012/closing-ceremony). These historical facts are manually checked inputs. Lean computes the dates, inclusion and weekday list.

## Scope of the rules

Section 1 disapplied [Sunday Trading Act 1994 Schedule 1 paragraph 2(1)](https://www.legislation.gov.uk/ukpga/1994/20/schedule/1/2012-07-22). It preserved [Schedule 3](https://www.legislation.gov.uk/ukpga/1994/20/schedule/3/2012-07-22) where that Schedule would otherwise apply. The model tests the Sunday vehicle loading restriction before 9 am, including the designated area, shop and opening conditions, covered activity and local consent with compliance. It makes no finding about a particular shop or other restrictions.

For qualifying notices, s.2 modifies [Employment Rights Act 1996 ss.41–42](https://www.legislation.gov.uk/ukpga/1996/18/section/41/2012-05-01). The ordinary end date uses the later of 21 July and the corresponding date two calendar months after delivery. The [s.42(2) exception](https://www.legislation.gov.uk/ukpga/1996/18/section/42/2012-05-01) uses one month beginning with delivery. An express suspension-only objection triggers a deemed opting-in notice at period end. The receipt tests dates under these readings, leaving worker status, notice validity, shop eligibility and the exception as inputs. Section 3(2)–(3) treats the reverted notice period as ending immediately after repeal in qualifying cases. The strict three-month condition remains an input. The model establishes no individual employment outcome.

## Verification

[Capture](capture.json) pins six official XML editions and lists the manually reviewed event sources. [Receipt](sources.json) records the clauses, dates, source hashes and [47 kernel checks](Checked.lean). Two general Lean theorems cover compliant loading permission and absence of an express statement. The legal reading and source selection remain human judgments. The tests and strict offline replay reproduced both generated files byte for byte.

```sh
d=results/2026-12-11/primary-2012/olympic-trading
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.olympic_trading_2012 --expect "$d/sources.json" --output "$t"
cmp "$d/sources.json" "$t/sources.json"
cmp "$d/Checked.lean" "$t/Checked.lean"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_olympic_trading_2012.py
```

With a cold cache add `--download` for the six official XML inputs. The ceremony dates stay fixed in the reviewed capture.
