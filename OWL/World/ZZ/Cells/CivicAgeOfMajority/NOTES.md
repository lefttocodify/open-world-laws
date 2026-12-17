# Zedland's age of majority: reading notes

Zedland and its law are invented.

## What the text says

- Civil Status Act 2003, section 4, as enacted: a person comes of age at 18.
- The same section from 1 January 2026, as the Cities Act 2025 amended it: each city sets the age of majority for persons domiciled in it. The mirror holds the consolidated text of that version, which is not authentic; it is the only text of that version.

## Classes

- Until 31 December 2025 no provision read gives a class a different answer: Civil Status Act 2003, section 4, as enacted, "A person comes of age at 18."
- From 1 January 2026, Civil Status Act 2003, section 4, "Each city sets the age of majority for persons domiciled in it.": a person domiciled in no city, whose age that sentence leaves to no one and no other text sets, so no rule: `no-city`.
- The classes the topic names:
  - a foreigner: section 4 was read in both wordings, and the text gives this class no different answer: the Act asks where a person is domiciled, not what nationality they have;
  - a person under a law of their own for a region or a group: section 4 was read in both wordings, and the text gives this class no different answer. The rule that each city makes from 1 January 2026 is what the general branch leaves to it;
  - a person who comes of age early, by marriage or by a court's or a parent's declaration: section 4 was read in both wordings, and the text gives this class no different answer. Harbour City's bylaw has such a rule, which its own cell gives;
  - a person under guardianship: section 4 was read in both wordings, and the text gives this class no different answer.

## Choices

- The rule has two dated versions. Until 31 December 2025 the answer is 18. From 1 January 2026 it is delegated to `.below`, every tier below Zedland, since the section leaves the age to each city for its own residents rather than to one of them.
- The same section is the basis of Zedland's interaction record for this topic, in `Interactions.lean`: from 1 January 2026 the topic is `exclusive` to the tiers below. The delegated answer and the record cite the same text.
- From 1 January 2026 the section leaves the age to each city "for persons domiciled in it", and says nothing of a person domiciled in no city. No other text sets an age (Searches), and the topic makes an age that no written rule of this tier sets `noRule`. So a person domiciled in no city is the exception `no-city`, on the local fact `noCity`, which answers `noRule` with the search, keeping the section as evidence. Until 31 December 2025 the Act gave any person the same age, so the class has no branch in that version.
- The standard person is domiciled in a city, so the standard answer from 2026 is the delegation (Left to a person).
- Harbour City's cell answers for the city.

## Searches

1. Zedland's acts in force at `laws.zz.example`, for "majority", "of age" and "capacity". Only the Civil Status Act sets or leaves the age.
2. Text mirror, ZZ at 73bd99d, every text, for the classes: majority, of age, domicil, marri, foreign. It found: Constitution, articles 38, 43, 44, 66 and 70; Civil Status Act 2003, section 4; Residence Act 2018, sections 2 and 9. Section 4 of the Civil Status Act, in its wording from 1 January 2026, gives the class `no-city`. The articles of the constitution speak of majorities of votes, and sections 2 and 9 of the Residence Act of the permits of foreign nationals; "marri" found nothing.

## Left to a person

- The standard person is taken to be domiciled in a city of Zedland. The topic says only that they are a national domiciled in the jurisdiction; from 1 January 2026 the Act leaves the age to each city for the persons domiciled in it, and a person domiciled in no city is the exception `no-city`.
