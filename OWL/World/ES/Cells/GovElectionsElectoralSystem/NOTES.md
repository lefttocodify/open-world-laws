# Spain's electoral system: reading notes

## What the text says

- The Constitution (`boe-a-1978-31229`), each provision in its one wording, of 29 December 1978. Its final provision: "Esta Constitución entrará en vigor el mismo día de la publicación de su texto oficial en el boletín oficial del Estado."
  - Article 66.1: "Las Cortes Generales representan al pueblo español y están formadas por el Congreso de los Diputados y el Senado."
  - Article 68.1: "El Congreso se compone de un mínimo de 300 y un máximo de 400 Diputados, elegidos por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la ley."
  - Article 68.2: "La circunscripción electoral es la provincia. Las poblaciones de Ceuta y Melilla estarán representadas cada una de ellas por un Diputado. La ley distribuirá el número total de Diputados, asignando una representación mínima inicial a cada circunscripción y distribuyendo los demás en proporción a la población."
  - Article 68.3: "La elección se verificará en cada circunscripción atendiendo a criterios de representación proporcional."
  - The eighth transitional provision, paragraph 3: "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación en las elecciones las normas vigentes con anterioridad", with three exceptions, on ineligibility and incompatibility, the age for voting and article 69.3.
- The Organic Law 5/1985 on the general electoral regime (`boe-a-1985-11672`), in its wording of 21 June 1985 unless said otherwise. Its final provision: "La presente Ley entrará en vigor al día siguiente de su publicación en el «Boletín Oficial del Estado»." The pinned manifest gives its publication as 20 June 1985, and the mirror dates its first wording 21 June 1985. Its repealing provision: "Quedan derogados el Real Decreto-ley 20/1977, de 18 de marzo, sobre normas electorales", with three other laws.
  - Article 161.1: "Para la elección de Diputados y Senadores, cada provincia constituirá una circunscripción electoral. Asimismo, las ciudades de Ceuta y Melilla serán consideradas, cada una de ellas, como circunscripciones electorales." Its wording of 3 July 2026 keeps 161.1 in the same words, and changes only the islands of 161.2, which are constituencies for the Senado.
  - Article 162, in its one wording:
    - 162.1: "El Congreso está formado por trescientos cincuenta Diputados."
    - 162.2: "A cada provincia le corresponde un mínimo inicial de dos Diputados. Las poblaciones de Ceuta y Melilla están representadas cada una de ellas por un Diputado."
    - 162.3: "Los doscientos cuarenta y ocho Diputados restantes se distribuyen entre las provincias en proporción a su población, conforme al siguiente procedimiento:" a quota of the population of the provinces divided by 248, a whole number of Diputados for each province by that quota, and the rest to the largest fractions.
    - 162.4: the decree that calls the election states the number of Diputados each constituency elects.
  - Article 163, in its one wording:
    - 163.1 a): "No se tienen en cuenta aquellas candidaturas que no hubieran obtenido, al menos, el 3 por 100 de los votos válidos emitidos en la circunscripción."
    - 163.1 b) orders the other candidatures by their votes.
    - 163.1 c): "Se divide el número de votos obtenidos por cada candidatura por 1, 2, 3, etcétera, hasta un número igual al de escaños correspondientes a la circunscripción" and "Los escaños se atribuyen a las candidaturas que obtengan los cocientes mayores en el cuadro, atendiendo a un orden decreciente." A worked example follows.
    - 163.1 d) breaks ties between quotients by the total votes, and then by lot; 163.1 e) gives a candidature's seats to its candidates in the order of the list.
    - 163.2: "En las circunscripciones de Ceuta y Melilla será proclamado electo el candidato que mayor número de votos hubiese obtenido."
  - Article 170: in Ceuta and Melilla each candidature for the Congreso includes a substitute candidate, and article 164.2 has the substitutes fill the vacancies there.

## Choices

- The lower chamber is the Congreso de los Diputados, of the two chambers that article 66.1 names. The Senado is left out, as the topic leaves out an upper chamber.
- The cell covers the Constitution from 29 December 1978, the day of its final provision, as the mirror dates its wording. It has two versions, one branch each, named `congreso`:
  - until 20 June 1985, the Constitution, with the rules in force before for elections;
  - from 21 June 1985, the electoral law.
- Until 20 June 1985 `parts` is `undetermined`, with one gap naming the Real Decreto-ley 20/1977, in the words of Spain's cell for `gov.elections.management-body`. Article 68.2 makes the province the constituency and gives Ceuta and Melilla one Diputado each, and article 68.3 asks for proportional representation in each constituency, but article 68.1 leaves the number of Diputados to the law and names no way of sharing the seats, and under paragraph 3 of the eighth transitional provision elections followed the rules in force before. The electoral law's repealing provision names them as that decree-law. How many seats each part filled, by which method and with which threshold is for them to say, and the text mirror does not hold them at the pin. The branch cites article 68.2 and paragraph 3.
- After the pin, the mirror's main holds the Real Decreto-ley 20/1977 as first published, but some of its articles there, articles 4 and 20 among them, have a marker and no wording, and name another entry of the gazette. A refresh after the pin moves would read it; these days may stay a gap even then.
- From 21 June 1985 `parts` has two parts:
  - The provinces: 348 seats, d'Hondt, at least two in each province, and a threshold of 3 per cent of the valid votes in the province.
    - `seats` is `.exactly 348`, citing articles 162.1, 162.2 and 162.3: of the 350 Diputados, Ceuta and Melilla have one each, and the other 348 are for the provinces. The figure is a sum that no quote states.
    - `formula` is `.proportional .dHondt`: article 163.1 c) divides each candidature's votes by 1, 2, 3 and on, and gives the seats to the largest quotients, which are the d'Hondt method's divisors as the topic gives them.
    - `magnitude` is `.atLeast 2`, citing article 162.2: each province has two Diputados to begin with, and article 162.3 shares the other 248 among the provinces by their population. No text sets a most.
    - `threshold` is 3 per cent of the valid votes, `bound := .atLeast` for "al menos", counted in each constituency, `scope := .district`, citing article 163.1 a).
  - Ceuta and Melilla: two seats, one each, by the most votes, and no threshold.
    - `seats` is `.exactly 2`, citing articles 162.2 and 161.1: each city is a constituency and has one Diputado.
    - `formula` is `.plurality`, from article 163.2: the candidate with the most votes is elected.
    - `magnitude` is `.exactly 1`, citing article 162.2.
    - `threshold` is `none`, citing article 163.2, the provision that sets the formula, as the topic asks for a formula that is not proportional.
- The list of parts cites articles 68.2 and 68.3 of the Constitution, and articles 161.1, 162.1, 163.1 c) and 163.2 of the electoral law.
- Which provinces there are, and how many seats each elects, are left out, as the topic leaves out the apportionment of seats among districts. The parts give the provinces' seats together, so the cell needs neither; article 162.4 has the decree that calls each election state the seats of each constituency.
- Ties between quotients (163.1 d) and the order in which a list's candidates take its seats (163.1 e) are left out, as the topic leaves out the ballot.

## Searches

1. Text mirror, ES at 9d06deb, every norm, every provision in every wording: "Hondt" or "cocientes". Found article 163.1 c) and d), article 205.4 of the electoral law, on the provincial councils' seats, and article 71 of the Workers' Statute (`boe-a-2015-11430`), on the elections of workers' representatives. None sets another method for the Congreso.
2. Text mirror, ES at 9d06deb, every norm, every provision in every wording: "votos válidos" with "por 100" or "%" in the same paragraph. Found article 163.1 a); article 180, which shares the councillors' seats as article 163.1 does with 5 per cent; article 227, on the subsidies for election costs; and article 64, on broadcast time. Only article 163.1 a) keeps a list out of the seats of the Congreso.
3. Text mirror, ES at 9d06deb, every norm, every provision in every wording: "Diputados" with "Ceuta" in the same paragraph. Found articles 68.2 of the Constitution, and 161.1, 162.2, 164.2, 170 and 75.1 of the electoral law. None sets another way of electing the Diputados of Ceuta and Melilla.
4. Text mirror, ES at 9d06deb, the manifest's titles: "20/1977" and "[Ee]lectoral". The Real Decreto-ley 20/1977 is not among them; of the norms whose titles name elections, the mirror holds the texts of the electoral law alone.
5. Text mirror, ES at 9d06deb, the electoral law's folder: the wordings of articles 161, 162 and 163. Article 162 and article 163 each have one wording, of 21 June 1985; article 161 has two, of 21 June 1985 and 3 July 2026.

## Left to a person

- The seats of the provinces, 348, and of Ceuta and Melilla, 2, are sums that no quote states: 350 less one Diputado each for Ceuta and Melilla, and one each for the two cities.
- Nothing else: from 21 June 1985 the text settles every part.
