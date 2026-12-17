# Zedland's annual leave: reading notes

Zedland and its law are invented.

## What the text says

- Working Time Act 2011, section 3: a worker is entitled to 25 working days of paid leave for each year of service. Working days are the 5 days from Monday to Friday, other than public holidays.
- Section 4: a worker under the age of 18 is entitled to 30 working days of paid leave for each year of service.

## Classes

- From 1 April 2011, Working Time Act 2011, section 4, "A worker under the age of 18 is entitled to 30 working days of paid leave for each year of service.": 30 working days: `young-worker`.
- The classes the topic names:
  - a young worker: `young-worker`;
  - a worker with longer service: sections 3 and 4 were read, and the text gives this class no different answer;
  - a worker in a sector: sections 3 and 4 were read, and the text gives this class no different answer;
  - a worker with a disability: sections 3 and 4 were read, and the text gives this class no different answer.

## Choices

- The unit is the Act's own: working days of a five-day week, `.workingDay 5`, citing the second sentence of section 3 beside the leave.
- The standard worker, 30 with one full year of service, gets 25 working days. A worker under 18 is the exception `young-worker`, with 30. The Act counts age on no particular day, so the cell reads it as the worker's age when the leave is asked about.
- The Act gives leave "for each year of service" and says nothing of a part year, so the cell answers for a full year, as the topic asks.
- The rule does not turn on how many days a week the worker works: the Act counts its own working days, whatever the worker's week.

## Searches

1. Zedland's acts in force at `laws.zz.example`, for "leave", "holiday" and "working days": no other text sets annual leave, more leave with longer service, or leave for a worker who works fewer days.
2. Text mirror, ZZ at 73bd99d, every text, for the classes: paid leave, year of service, disab, sector. It found: Working Time Act 2011, sections 3 and 4. Section 4 of the Working Time Act gives the class `young-worker`; "disab" and "sector" found nothing.

## Left to a person

Nothing.
