# Two Church Instrument publication questions

The [source comparison](sources.json) establishes two features of the official Statute Law Database XML. Neither can be attributed to an original signed instrument on the available evidence.

- **Mission and Pastoral, 2012 No. 1.** [Section 1(1)](https://www.legislation.gov.uk/ukci/2012/1/section/1/sld/created) gives the Mission and Pastoral title. An unnumbered text node between (1) and (2) gives an Ecclesiastical Fees title. It exactly matches [2011 No. 1, section 1](https://www.legislation.gov.uk/ukci/2011/1/section/1/sld/created). Section 1(2) defines the Measure as Mission and Pastoral. The second citation is outside both numbered paragraphs.
- **Care of Cathedrals, 2011 No. 2.** [Section 2](https://www.legislation.gov.uk/ukci/2011/2/section/2/sld/created) refers to “the following provisions” and names 1 September 2011. The next element is the signature. There is no list or schedule. The [explanatory note](https://www.legislation.gov.uk/ukci/2011/2/note/sld/created) describes the whole Measure and expressly disclaims being part of the instrument. This comparison leaves the appointment's scope open.

The publisher's [2012 resources](https://www.legislation.gov.uk/ukci/2012/1/resources) and [2011 resources](https://www.legislation.gov.uk/ukci/2011/2/resources) list no associated documents. The XML metadata provides no separate original print or correction slip. Both the resources and XML advertise PDF renderings. None of the four links yielded a verifiable PDF during this check. The replay verifies the three XML records and both resource listings only. It makes no determination of legal effect.

```bash
d=results/2026-12-11/primary-2011/church-print
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.church_print_2011 --expect "$d/sources.json" --output "$t"
cmp "$d/sources.json" "$t/sources.json"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_church_print_2011.py
```
