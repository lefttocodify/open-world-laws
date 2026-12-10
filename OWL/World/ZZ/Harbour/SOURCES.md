# Harbour City: source guide

Harbour City (`ZZ/harbour`) is an invented city in Zedland. None of its law is the law of any real place. Every text it cites is in the text mirror, in the folder `ZZ--harbour`, and ends with a sentence saying it is invented.

## Publisher

Harbour City Council publishes its bylaws at `council.harbour.zz.example`, under CC BY 4.0. The council publishes in English only, and English is authentic.

## How texts are cut

A provision is a numbered section of a bylaw. Provision ids are the bylaw's short name and the number: `wage-bylaw/2`, `ombudsman-bylaw/3`.

## Bylaws the cells rely on

| Bylaw | Id in the mirror | In force |
| --- | --- | --- |
| Majority Bylaw 2026 | `majority-bylaw` | 1 January 2026 |
| Minimum Wage Bylaw 2026 | `wage-bylaw` | 1 July 2026 |
| Ombudsman Bylaw 2026 | `ombudsman-bylaw` | 1 September 2026 |
| Family Leave Bylaw 2026 | `family-leave-bylaw` | 1 October 2026 |

## Relation to Zedland

Harbour City is a city of Zedland, under section 2 of Zedland's Cities Act 2025. Section 6 of Zedland's Wage Act 2025 lets a city set a minimum wage higher than the national rate; Zedland's `Interactions.lean` records it as a floor. Section 5 of Zedland's Family Leave Act 2016 lets a city give parents more leave than the Act gives, which `Interactions.lean` records as a floor too. From 1 January 2026 section 4 of Zedland's Civil Status Act 2003 leaves the age of majority to each city, for the persons domiciled in it; Zedland's `Interactions.lean` records the topic as exclusive to the tiers below.
