# Signály: proč zrovna oni a proč teď

Obor a místo řeknou, kdo by mohl koupit. Signál řekne, kdo má důvod koupit teď. Vyber si dva tři, které souvisejí s tím, co uživatel prodává; ostatní ignoruj.

## Co v Lustru najdeš a co to může znamenat

| Signál | Kde | Co může znamenat |
| --- | --- | --- |
| Firma vznikla v posledních 12 měsících | `hledat` i profil: datum vzniku | Teprve vybírá dodavatele, ještě nemá zaběhnuté nástroje |
| Nová provozovna | profil se sekcí `zivnosti`: aktivní provozovny s datem | Růst. Potřebuje vybavení, lidi, marketing, jednotný systém pro víc poboček |
| Nový jednatel nebo majitel | poslední důležité změny, `historie_firmy` s `jen_dulezite` | Přehodnocuje smlouvy po předchůdci |
| Víc firem jednoho majitele | vedení v profilu, pak `osoba` | Jedno rozhodnutí, několik prodejů |
| Přestěhovala se | poslední důležité změny | Stěhování, připojení, pojištění, nábytek, úklid |
| Nová smlouva se státem nebo vyhraná zakázka | sekce `verejne_penize`, `smlouvy_firmy` | Bude shánět lidi, materiál, subdodavatele, financování |
| Dotace nebo projekt z fondů EU | sekce `verejne_penize` | Má na investici peníze a termín, do kdy je utratit |
| Vozový park roste nebo stárne | profil: počet, stáří, paliva, vývoj po letech | Leasing, servis, pneumatiky, telematika, pojištění, dobíjení |
| Počet zaměstnanců | profil: kategorie podle ČSÚ | Od zhruba 10 lidí dávají smysl benefity, docházka, školení, HR systém |
| Způsob jednání za firmu | profil | „Samostatně“ = rozhodne jeden člověk. „Společně dva jednatelé“ = počítej se dvěma |

### Co jako signál jen vypadá

- **Datum „od“ u jednatele, společníka nebo živnosti.** Mění se i přepisem zápisu nebo stěhováním. Novou osobu ber vážně, až když ji ukazují „Poslední důležité změny“ jako příchod.
- **Nová provozovna v rejstříku** může být podnik, který na místě stojí roky a jen změnil provozovatele. Ověř na webu, odkdy tam je.
- **Počet vozidel v profilu** může zahrnovat i vyřazené a zaniklé kusy a nerozlišuje dodávku od náklaďáku. Když na počtu záleží, otevři `vozovy_park` a počítej jen vozidla se stavem „provozované“. Průměrné stáří přes 15 let znamená, že část parku stojí na papíře.
- **Firma jako provozovatel, ale ne vlastník vozidla** nejspíš jezdí na leasing.

Signál je domněnka, ne fakt. Piš „od června druhá provozovna, nejspíš řeší, jak sjednotit obě pobočky“, ne „potřebují jednotný systém“.

## Příklady podle toho, co uživatel prodává

- **Věrnostní nebo rezervační aplikace pro podniky:** víc provozoven, nový podnik, majitel s více firmami, jednatel, který rozhoduje sám. Vyřaď závodní jídelny, catering bez podniku a franšízy.
- **Leasing, telematika, pneuservis:** počet a stáří vozidel, paliva, růst parku. Přes `vozovy_park` otevři jen firmy, které jinak prošly, výpis je dlouhý.
- **Účetnictví a daně:** nové firmy, noví jednatelé, firmy do 10 lidí, chybějící závěrky ve sbírce listin.
- **Stavební materiál a subdodávky:** čerstvé smlouvy s obcemi, vyhrané zakázky.
- **Nábor a HR:** 10–50 zaměstnanců, nová provozovna, velká nová zakázka.
- **Web, marketing, fotky:** nový podnik, nový majitel, zastaralý nebo žádný web (zkontroluj ho, v Lustru to není).
- **Pojištění:** nová provozovna, rostoucí vozový park, čerstvá velká zakázka.

## Kdy opatrně

- Insolvence, likvidace, zánik: vyřaď.
- Nespolehlivý plátce DPH, záporný vlastní kapitál: prodat jde, ale radši předem nebo se zálohou. Napiš to do sloupce „Pozor na“.
- Nový jednatel, nové sídlo a nový společník krátce po sobě: může to být prodaná nebo přebíraná firma. Ověř historii, než ji pošleš nahoru.
- Tržby a zisk v profilu často nejsou. Dotáhne je finanční analýza za kredity, viz níž.

## Finance: kdo si to může dovolit

Čísla ze závěrek řeknou, jestli má firma z čeho platit a jestli roste, a některé ukazatele ukážou i potřebu. Souhrn je v `profil_firmy`, všechny výkazy a ukazatele po letech v sekci `finance`. Když chybí, nabídni finanční analýzu (SKILL.md, krok 7).

| Co v číslech vidíš | Co může znamenat | Komu se hodí |
| --- | --- | --- |
| Tržby rostou dva tři roky po sobě | Roste a investuje, nové pobočky, lidi, vybavení | Skoro každému |
| Zisk několik let po sobě, vlastní kapitál roste | Má z čeho platit a nepřežívá od měsíce k měsíci | Dražší produkty, delší smlouvy |
| Hodně peněz na účtu proti nákladům | Rezerva na investici; dělí se peníze ročními náklady (výkonová spotřeba + osobní náklady) | Investice, vybavení, software |
| Ztráta, nebo záporný vlastní kapitál | Šetří, nebo je v potížích | Levnější varianta, splátky, platba předem. Do „Pozor na“ |
| Vysoká zadluženost (cizí zdroje nad 70 % aktiv) | Další úvěr ani leasing nejspíš nedostane | Opatrně u leasingu a financování |
| Odepsanost majetku nad 70 % | Stroje, auta a vybavení dosluhují | Obnova vybavení, leasing, servis |
| Osobní náklady rostou rychleji než tržby | Lidé jsou drahý problém | Automatizace, software, outsourcing |
| Dlouhá doba inkasa pohledávek (nad 60 dnů) | Zákazníci platí pozdě, firmě chybí peníze | Faktoring, vymáhání, fakturační software |
| Velké zásoby proti tržbám | Peníze leží ve skladu | Skladový software, logistika |

Z čísel nedělej skóre ani verdikt („zdravá firma“). Napiš, co vidíš, a co to může znamenat pro prodej: „7,3 mil. Kč na účtu a třetí rok v zisku, na roční předplatné má“. Čísla jsou z poslední zveřejněné závěrky, uváděj rok.
