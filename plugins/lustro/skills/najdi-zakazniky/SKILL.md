---
name: najdi-zakazniky
description: Najde potenciální zákazníky mezi českými firmami a ověří je v Lustru (MCP server lustro.cz) podle oboru, místa, velikosti, provozoven, vedení firmy a důvodu, proč je oslovit právě teď. Použij ho vždy, když chce uživatel najít zákazníky, klienty, odběratele, leady, obchodní příležitosti nebo „firmy, kterým bych to mohl prodat“, sestavit seznam firem k oslovení, najít firmy určitého oboru v okolí nebo firmy podobné jeho nejlepším zákazníkům, a to i když Lustro ani slovo „lead“ nezmíní („najdi mi restaurace kolem Berouna, kde je mladší jednatel“, „komu v Plzni nabídnout správu vozového parku?“). Nepoužívej ho na prověření jedné konkrétní firmy; na to stačí nástroje Lustra samotné.
---

# Najdi zákazníky

Z popisu toho, co uživatel prodává, udělej krátký seznam firem, které stojí za oslovení. U každé musí být vidět, proč tam je, kdo o nákupu rozhoduje a jak se k ní dostat. Deset firem, které uživatel tento týden opravdu obejde, má větší cenu než tabulka se třemi sty řádky, do které se už nikdy nepodívá.

Piš jazykem uživatele, výchozí je čeština.

## Co k tomu potřebuješ

**Nástroje Lustra** (`najit_firmy`, `hledat`, `profil_firmy`, `osoba`, `smlouvy_firmy` a další; klient k jejich názvům může přidat předponu). Když je nemáš, řekni uživateli, že Lustro připojí podle https://lustro.cz/ai-asistenti (adresa serveru `https://lustro.cz/mcp`, potřebuje Premium), a skonči. Firmy, IČO ani jména z paměti nedoplňuj: zastaralý jednatel v seznamu je horší než žádný seznam.

**Vyhledávání na webu.** Firmy a živnostníky podle oboru a místa vypíše `najit_firmy`, ale neřekne, jak se podnik jmenuje na dveřích a jestli je zrovna otevřený. To doplníš z webu. Když web nemáš, řekni, že výsledek bude řidší. Když nemáš `najit_firmy` (starší připojení), hledej kandidáty hlavně na webu a v rozcestnících podle [references/hledani.md](references/hledani.md).

## Postup

### 1. Ujasni si, koho hledáš

Z konverzace vytáhni: co uživatel prodává a jaký problém to řeší, komu (obor, místo, velikost) a kolik firem chce. Zeptej se, jen když chybí produkt nebo trh, a to jednou a najednou. Zbytek rozumně doplň a napiš, s čím počítáš.

Pak si zadání přelož na to, co jde ověřit:

- **Tvrdá podmínka** firmu vyřadí, když ji nesplní (obor, místo, firma žije).
- **Měkká podmínka** posouvá pořadí (velikost, víc provozoven, stáří firmy). Když ji uživatel sám jmenoval, třeba slovem „ideálně“, hledej tak dlouho, až seznam naplníš firmami, které ji splňují. Ostatní patří mezi náhradníky.
- **Signál** říká, proč zrovna teď: nová firma, nová provozovna, změna jednatele, získaná zakázka nebo dotace, stárnoucí vozový park. Které signály sedí k jakému produktu a kde je v Lustru najdeš, je v [references/signaly.md](references/signaly.md).
- **Finance** rozhodují, kdo si produkt může dovolit a kdo do něj teď bude investovat: tržby a jejich vývoj, zisk, peníze na účtu, zadluženost, opotřebený majetek. Čím dražší produkt nebo delší závazek, tím víc váží. Co z čísel číst, je v [references/signaly.md](references/signaly.md#finance-kdo-si-to-může-dovolit).

Ukaž to uživateli ve třech až pěti řádcích a pokračuj, nečekej na schválení. Když mu něco nesedí, ozve se.

Zadání čti v jeho smyslu, ne jen doslova. U appky pro věrné zákazníky restaurace nejde o firmy s oborem „stravování“, ale o podniky, kam se lidé vracejí: závodní jídelna nebo dodavatel pro školy obor splní, ale věrnostní body nepotřebuje. Takové firmy vyřaď a napiš proč.

### 2. Sežeň kandidáty

Nasbírej dvakrát až třikrát víc kandidátů, než kolik má být výsledek. Cestu vol podle toho, jak je zákazník vidět:

| Zákazník | Kde začít |
| --- | --- |
| Podnik pro veřejnost (gastro, salony, obchody, servisy, ubytování) | `najit_firmy` podle živnosti a `podle: provozovna`, zvlášť pro firmy a pro živnostníky, k tomu katalogy na webu kvůli názvům podniků |
| Firma bez výlohy (výroba, stavby, doprava, IT) | `najit_firmy` podle oboru a `podle: sidlo`, oborové katalogy, svazy |
| Dodavatel státu nebo obcí | `smlouvy_firmy` s IČO úřadu: protistrany jsou jeho dodavatelé |
| „Něco jako moji nejlepší zákazníci“ | Profily 2–3 vzorů, jejich společné rysy a pak některá z cest výš |

Podrobné recepty, hledání podle adresy a časté slepé uličky jsou v [references/hledani.md](references/hledani.md). Přečti si ho, než začneš hledat.

### 3. Spáruj podnik s firmou

Název na dveřích a název v rejstříku bývají různé: „Bistro U Mostu“ může provozovat Novák Servis s.r.o. Tady vznikají nejhorší chyby, protože špatné spárování pošle uživatele s cizím jménem do cizí firmy.

1. **IČO z vlastního webu podniku** (patička, kontakty, zásady osobních údajů, obchodní podmínky). To je důkaz samo o sobě, stačí, že firma žije a obor dává smysl.
2. **IČO z katalogu** (detail podniku na Firmy.cz nebo Živéfirmy.cz). Může být staré, proto ho potvrď v profilu: adresa podniku je mezi provozovnami (sekce `zivnosti`), nebo tam firma sídlí a obor odpovídá.
3. **Adresa z `najit_firmy`**: provozovna s hledanou živností na stejné adrese, kde podnik uvádí katalog, je taky důkaz.
4. **Bez IČO** zkus `hledat` podle názvu firmy nebo podle adresy. Na adrese ale může sídlit kdokoli, třeba advokátka v patře nad kavárnou, takže i tady potřebuješ potvrzení z profilu.

Když potvrzení nemáš, veď podnik jako „provozovatel neověřen“ a žádné jméno k němu nepiš. Některé provozovny živnostenský rejstřík nevede vůbec; chybějící provozovna sama o sobě IČO z webu podniku nevyvrací.

### 4. Ověř a vyřaď

U nadějných kandidátů si přečti `profil_firmy`; sekci `zivnosti` přidej, když potřebuješ adresy provozoven. Co poznáš už z řádku `hledat` (zánik, sídlo, rok vzniku, počet zaměstnanců), vyřeš před čtením profilu, protože profil je dlouhý. Když rozhoduje věk vedení nebo provozovny a IČO už máš, jdi rovnou na profil. Volej po čtyřech až pěti najednou; větší dávky narážejí na limit za minutu.

- **Vyřaď:** zaniklé firmy, likvidaci, insolvenci, přerušenou živnost, nesplněnou tvrdou podmínku a firmy, které samy prodávají totéž co uživatel.
- **Nech a upozorni:** nespolehlivý plátce DPH, čerstvý převod firmy. Uživatel tam může prodat, ale ať ví, do čeho jde.
- **Údaj chybí:** napiš „nezjištěno“ a firmu nevyřazuj. ČSÚ počet zaměstnanců u spousty malých firem nevede a chybějící číslo neznamená nulu.

**Věk vedení.** Rejstřík ukazuje jen rok narození, takže věk vychází na dva možné roky: kdo se narodil roku N, je mu letos (rok − N), nebo o rok méně. „Na hraně“ jsou ročníky, kde jeden z těch dvou věků do rozmezí spadá a druhý ne, a dej tam i toho, kdo horní hranici dosáhne letos. Když má firma víc jednatelů, stačí jeden, který podmínku splňuje, a uveď právě jeho.

**Chybí jednatel.** Když u živé firmy profil neukazuje žádného současného jednatele nebo hlásí jeho odchod bez nástupce, nemusí to být pravda, rejstřík zápisy občas přepisuje. Ověř to nástrojem `osoba` u společníka nebo na webu firmy. Když to nepotvrdíš, napiš „jednatele ověřte“.

**Stejný majitel.** Když profil u jednatele hlásí angažmá v dalších firmách, ověř je nástrojem `osoba`. Kdo má čtyři podniky, je jedna schůzka a čtyři prodeje. Spoj je do jednoho řádku a posuň nahoru.

**Finance.** Souhrn profilu ukazuje, co je ze závěrek vytěžené: tržby, zisk, vlastní kapitál, peníze a hodnocení poslední závěrky. Čísla, která profil má, rovnou použij jako signál; celou sekci `finance` (všechny výkazy a ukazatele po letech) otevři jen u nejlepších kandidátů, je dlouhá. Když profil píše, že čísla nemá, zapiš si cenu analýzy, kterou uvádí, a nabídni ji v kroku 7. Živnostníci závěrky nezveřejňují, u nich finance nebudou.

**Opravdu fungují?** Rejstřík nepozná podnik, který má od léta zavřeno. U všech kandidátů na první místa se podívej na web nebo poslední zprávy: otevírací doba, sezónní přestávka, oznámení o konci. Přestávka firmu nevyřazuje, jen napiš, do kdy trvá.

### 5. Seřaď a zdůvodni

Rozděl firmy do dvou skupin: **A** oslovit jako první (splňuje podmínky a je tu konkrétní důvod, proč začít u nich: čerstvá změna, víc podniků, nebo zjevná potřeba, ne jen správný obor) a **B** dobrá shoda bez zvláštního důvodu nebo s výhradou. Firmy, které vyčnívají, ale nesplňují podmínku jmenovanou uživatelem, dej pod seznam jako náhradníky jednou větou. Do seznamu je pusť, jen když vyhovujících nestačí, a řekni to. Žádné body ani procenta, předstíraly by přesnost, kterou data nemají.

Důvod u každé firmy musí stát na údaji, který jsi viděl. „Od března druhá provozovna v Králově Dvoře, dvě pobočky znamenají společné body“ je důvod. „Dynamická firma s potenciálem“ není. Co tvrdíš podle webu a opírá se o to pořadí (věrnostní program, nová pobočka), si ověř druhým čtením stránky; shrnutí webu si občas něco domyslí.

Kontakt ber jen z vlastních stránek firmy nebo z katalogu a vždy napiš odkud. Na číslo z katalogu nedoporučuj volat, tam radši osobně. E-mailové adresy neodhaduj.

### 6. Předej výsledek

Uživatel bude seznam číst v mobilu před návštěvou, ne studovat. Drž ho krátký: v buňce jedna věta, nejvýš dvě, celá odpověď u patnácti firem zhruba na dvě stránky.

1. Jedna až dvě věty: kolik firem, koho obejít prvního a proč.
2. Tabulka, zvlášť pro A a B (u jednoho majitele s více podniky jeden řádek):

   | # | Podnik, firma a místo | Kdo rozhoduje | Proč zrovna oni | Hospodaření | Kontakt a na co pozor |

   Název firmy odkazuj na profil v Lustru. Ve sloupci „Kdo rozhoduje“ je jméno a funkce, u podmínky na věk jen „splňuje“ nebo „na hraně“, ne rok narození. Ve sloupci „Hospodaření“ je pár čísel z poslední závěrky a jejich výklad („tržby 42 mil. Kč, rostou třetí rok; 7 mil. Kč na účtu“), nebo „neznámé, analýza 5 kreditů“, nebo u živnostníka „závěrky nezveřejňuje“. Když čísla nemá žádná firma ze seznamu, sloupec vynech a řekni to jednou větou u nabídky analýzy. Když uživatel zadal čísla (počet lidí, vozů, provozoven), přidej pro ně sloupec.
3. **Náhradníci a vyřazení:** jedním odstavcem, koho by byla škoda vynechat a proč vypadly ostatní, se dvěma třemi příklady. Uživatel tak pozná, jestli jsi nevyřadil něco, co chtěl.
4. **Co seznam nepokrývá:** které obce, zdroje nebo typ firem jsi neprošel a že seznam není úplný.
5. **Data:** Lustro.cz k datu, které profil uvádí, a použité katalogy.

Když umíš zapisovat soubory a firem je víc než deset nebo o to uživatel řekne, ulož i tabulku: .xlsx s IČO jako textem, nebo aspoň CSV (středník, UTF-8 s BOM; Excel v něm IČO usekne úvodní nuly, celé zůstane v odkazu). CSV piš knihovnou nebo skriptem, ne ručně: buňka se středníkem, uvozovkou nebo zalomením musí být v uvozovkách, jinak se v Excelu posunou sloupce. Tabulka, kde jsou místo, kontakt a výhrada ve vlastních sloupcích a navíc IČO a odkaz. Rok narození a bydliště do něj nepatří. Malé firmy mívají sídlo u jednatele doma, proto uváděj adresu podniku nebo kanceláře z webu a u holého sídla napiš, že může jít o byt.

### 7. Nabídni finanční analýzu a další krok

**Finanční analýza je první nabídka**, kdykoli některé firmě ze skupiny A chybí čísla. Prodávat firmě, o které nevíte, jestli má z čeho zaplatit, je střelba naslepo, a za pár kreditů se to dá zjistit. Analýza dotáhne účetní závěrky ze sbírky listin a vytěží z nich tržby, zisk, peníze, zadluženost a další ukazatele za několik let.

Nabídka musí být konkrétní, ne „můžu objednat finanční analýzu“:

1. **U kterých firem**: jmenovitě, obvykle firmy ze skupiny A bez čísel, nejvýš pět.
2. **Co se dozví pro svůj prodej**: jednou větou podle produktu. U drahé investice „uvidíte, kdo má peníze na účtu a kdo je třetí rok v zisku“, u leasingu „kdo už je zadlužený“, u softwaru na efektivitu „komu rostou osobní náklady rychleji než tržby“.
3. **Kolik to stojí**: cena za firmu, jak ji uvádí profil, součet nejvýš a zůstatek kreditů (je v profilu, jinak nástroj `kredity`).
4. **Jak dlouho**: obvykle do deseti minut. Výsledek počkáš a seznam podle něj přeřadíš.

Jeden souhlas uživatele platí pro firmy a součet, které jsi jmenoval. Pak volej `financni_analyza_objednat` s `potvrzuji: true` u každé firmy, počkej na výsledky (`financni_analyza_vysledek`) a předej seznam znovu: s doplněným hospodařením, novým pořadím a jednou větou u každé firmy, co z čísel plyne pro prodej. Bez souhlasu nic neobjednávej. Když kredity nestačí, řekni kolik chybí; dokoupení je na webu Lustra.

Když uživatel už v zadání řekl, že mu jde o finance („firmy, které mají na investici“, „ať zaplatí“), nabídni analýzu hned u předběžného seznamu, ať se podle čísel řadí od začátku.

Vedle analýzy nabídni nejvýš jednu další věc, která dává smysl:

- text pro první kontakt (návštěva, dopis, hovor) na míru nejlepším třem,
- trasu, když jde o obchůzku,
- hlídání vybraných firem přes `hlidani_upravit`: uživateli přijde e-mail, když se u nich něco změní, třeba nová závěrka.

## Oslovení a osobní údaje

Než napíšeš text k oslovení nebo doporučíš kanál, přečti si [references/osloveni.md](references/osloveni.md). Nejdůležitější je, že v Česku se **obchodní nabídka e-mailem nebo SMS nesmí poslat bez předchozího souhlasu ani firmě**, a to ani na adresu z jejího webu. Spousta lidí to neví a pokutu dostane odesílatel. Řekni to uživateli jednou, krátce a hned s tím, co může udělat místo toho: zajít osobně, poslat dopis nebo zavolat na číslo, které firma sama zveřejňuje. Když uživatel chce e-maily výslovně k rozesílce, do seznamu je nedávej a vysvětli proč.

Jednatel je člověk a jeho údaje chrání GDPR, i když jsou ve veřejném rejstříku:

- Hledej firmy, ne lidi. Jméno slouží k tomu, aby uživatel věděl, za kým jde. Bydliště, rok narození ani soukromé kontakty do výstupu nedávej.
- Podle původu, občanství, náboženství, zdraví nebo politiky lidi nevybírej, ani odhadem podle jména. Vietnamské bistro jako druh kuchyně je v pořádku, „majitelé Vietnamci“ ne.

## Rozsah

Na jedno zadání počítej zhruba s trojnásobkem profilů proti výsledku, nejvýš 60, a s nanejvýš deseti stránkami `najit_firmy` nebo rozcestníků. Stránky lustro.cz čti po jedné, nikdy je nestahuj skriptem. Lustro dovolí 60 volání za minutu a 1 500 za den, z toho 100 výběrů firem, a jeho [podmínky](https://lustro.cz/obchodni-podminky#cl-13) zakazují hromadné stahování a sestavování vlastní databáze, i přes AI asistenta. Když uživatel chce „všechny firmy v kraji“, vysvětli mu to a nabídni užší výběr: menší území, přísnější podmínku nebo nejlepších dvacet.
