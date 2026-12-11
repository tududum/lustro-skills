# Jak najít kandidáty

Obsah: [Nástroj najit_firmy](#nástroj-najit_firmy) · [Podniky pro veřejnost](#podniky-pro-veřejnost) · [Firmy bez výlohy](#firmy-bez-výlohy) · [Dodavatelé státu a obcí](#dodavatelé-státu-a-obcí) · [Podobní nejlepším zákazníkům](#podobní-nejlepším-zákazníkům) · [Jak se chová nástroj hledat](#jak-se-chová-nástroj-hledat) · [Slepé uličky](#slepé-uličky)

## Nástroj najit_firmy

Nejrychlejší začátek: vypíše živé firmy podle oboru (`obor`, kódy CZ-NACE) nebo živnosti (`zivnost`), místa a velikosti, 30 na stránku.

- **Podniky pro veřejnost hledej podle provozovny a živnosti:** `zivnost: ["Hostinská činnost"], okres: ["Beroun"], podle: "provozovna"`. Podle oboru a sídla bys jich minul většinu: restauraci v Berouně běžně vede firma z Prahy, kterou statistika zařadila jinam.
- **Firmy bez výlohy podle oboru a sídla:** `obor: ["41", "43"], okres: ["Plzeň-město", "Rokycany"], zamestnanci_od: 10, zamestnanci_do: 50`.
- **Názvy živností**, které se hodí: Hostinská činnost (restaurace, bary, kavárny i závodní jídelny); Holičství, kadeřnictví; Kosmetické služby; Pedikúra, manikúra; Masérské, rekondiční a regenerační služby; Opravy silničních vozidel; Pekařství, cukrářství; Ubytovací služby; Zednictví; Vodoinstalatérství, topenářství. Stačí část názvu. Jinou živnost opiš z profilu firmy, jaké hledáš.
- **Řetězce a velké firmy** jsou nahoře. Když je nechceš, dej `zamestnanci_do: 49`. Firmy s neuvedeným počtem lidí projdou také, a tak to má být, bývají to ty malé.
- **Co vyřadit už ze seznamu:** supermarkety, čerpací stanice, nemocnice, školní a závodní jídelny. Hostinskou živnost mají i ony.
- **Věk vedení ani jména výběr neuvádí.** Přečti je v `profil_firmy` u těch, které jinak sedí.
- Výběr končí u 300 firem. Když jich je víc, rozděl území nebo přidej velikost; nestránkuj do konce jen proto, že to jde. Živnost podle sídla v celé Praze nebo Brně nástroj odmítne jako moc širokou; použij `podle: "provozovna"`, nebo přidej obor.
- **Živnostníci jsou zvlášť** pod `typ: "zivnostnici"`. V gastru, kadeřnictvích a řemeslech jich bývá víc než firem, projdi tedy obojí. Jsou to lidé: adresu používej jen tu z provozovny nebo z webu podniku, u sídla nástroj ukazuje jen obec, protože tam často bydlí.

## Podniky pro veřejnost

Gastro, kadeřnictví, fitka, obchody, autoservisy, penziony.

1. **Území rozlož na obce.** „Okolí Berouna“ je Beroun, Králův Dvůr, Hořovice, Zdice, Žebrák a další. Obce okresu i s počty firem vypíše `https://lustro.cz/firmy/okres/beroun` (všechny okresy: `https://lustro.cz/firmy`). Menší obce nevynechávej: katalogy je mívají řídké, a právě tam konkurence neobchází.
2. **Projdi 2–3 různé zdroje.** Nejvíc obvykle dají dva:
   - **Firmy.cz**: výpis podle oboru a okresu, pak detail podniku. Detail většinou uvádí IČO provozovatele. Spolehlivý řetěz je výpis → detail → IČO → `hledat` → `profil_firmy`.
   - **Městské nebo turistické infocentrum**: u gastra, ubytování a služeb často jediný úplný seznam za celý okres i s webem a telefonem.

   Doplň Živéfirmy.cz (taky uvádí IČO), Mapy.cz a oborové katalogy (u gastra Restu, Menicka.cz, Lunchtime). Obecné dotazy typu „nová kavárna Beroun“ skoro nic nedají; hledej konkrétní podnik nebo zprávy v místních novinách.
3. **Bez `najit_firmy`** doplň zbytek rozcestníkem podle názvu: rozcestník obce na Lustru (`https://lustro.cz/firmy/obec/…`) je seřazený podle počtu zaměstnanců a u malých obcí má jednu až tři stránky. Názvy se slovy gastro, restaurant, bar nebo catering poznáš hned; u ostatních název obor neprozradí.
4. **Dohledej provozovatele** podle kroku 3 ve SKILL.md.

Řada podniků běží na živnostníka, v gastru je jich víc než firem. Patří do výběru, když provozují skutečný podnik. Prověř je stejně jako firmy. Rozcestníky Lustra na webu je jménem neuvádějí, `najit_firmy` ano.

U salonů a podobných služeb lidé často pracují pod jednou značkou každý na své IČO. Zjisti, jestli nakupuje podnik, nebo každý sám.

Sídlo není provozovna. Restauraci v Berouně může provozovat firma z Prahy a firma se sídlem v Berouně může vařit v Plzni. Rozhoduje, co uživatel potřebuje: kdo prodává do podniku, toho zajímá provozovna.

## Firmy bez výlohy

Výroba, stavby, doprava, velkoobchod, IT, účetní.

Začni nástrojem `najit_firmy`. Když ho nemáš, nebo chceš vidět žebříček:

- **Rozcestník oboru** `https://lustro.cz/obor` → oddíl nebo skupina CZ-NACE: až 1 000 největších firem v republice podle zaměstnanců, u každé město. Dobré pro „firmy nad 50 lidí v oboru X“. Na malé firmy v jednom okrese nestačí, do žebříčku se nedostanou.
- **Rozcestník obce nebo okresu** `https://lustro.cz/firmy`: největší firmy v místě, obor u nich uvedený není. Vyber podle názvu a velikosti a obor ověř v profilu. Seznam je seřazený podle zaměstnanců, takže pásmo 10–49 lidí bývá u běžného okresu na stránkách 2–4 a první stránku můžeš přeskočit. U krajského města je až hluboko v pořadí; rozcestník vynech a jdi přes katalogy a smlouvy městských firem (vodárna, správa silnic, dopravní podnik).
- **Oborové svazy, veletrhy, katalogy** vystavovatelů a členů. Bývají přesnější než jakýkoli obecný katalog, protože firma tam je z vlastní vůle.

Obor v Lustru je hlavní činnost podle ČSÚ a nemusí sedět na to, čím se firma opravdu živí: restauraci může provozovat firma, kterou statistika vede jako výrobu nebo maloobchod. Ověř si ho ještě podle živností a webu. Stavební firma se sídlem na virtuální adrese v Praze může mít celý provoz v Chrástu; skutečné místo řekne její web.

## Dodavatelé státu a obcí

`smlouvy_firmy` funguje i pro úřad: zadej IČO města, nemocnice, školy nebo kraje a dostaneš jeho smlouvy od nejnovější, s předmětem, cenou a protistranou včetně IČO. Protistrany jsou firmy, které mají právě teď práci.

Hodí se, když uživatel prodává stavebním firmám, dodavatelům techniky, projektantům nebo úklidu. Nejlepší bývají městské firmy a správci sítí: objednávky vodárny rovnou ukážou, kdo k nim denně vyjíždí. Dvě tři stránky u jednoho úřadu většinou stačí. Banky, správce sítí, příspěvkové organizace úřadu a soukromé osoby přeskoč.

## Podobní nejlepším zákazníkům

1. Nech si od uživatele říct 2–3 nejlepší zákazníky a přečti jejich profily se sekcí `zivnosti`.
2. Najdi, co mají společného a u ostatních firem to není: obor, velikost, stáří, počet provozoven, vozidla, smlouvy se státem, kdo rozhoduje.
3. Ukaž to uživateli jednou větou („všichni tři jsou rodinné firmy s 6–20 lidmi a vlastními dodávkami“) a hledej podle toho některou z cest výš.

Sekce `sousede` vypisuje „podobné firmy“, jenže jsou to největší firmy oboru v celé republice. Na malé místní zákazníky nepomůže.

## Jak se chová nástroj hledat

- **Rozsah firmy** hledá slova v názvu, na diakritice a pořadí nezáleží. Místo nefiltruje: „restaurace Beroun“ najde jen firmu, která má v názvu obě slova. Samotné „restaurace“ vrátí prvních 30 z celé republiky, od nejkratšího názvu. Vyplatí se u neobvyklého slova a u oborů, které se v názvu samy ohlásí („hair studio“, „pneuservis“); místo pak poznáš z adresy v řádku.
- **IČO** je nejjistější dotaz: jedno volání, jedna firma, a hned vidíš, jestli žije, kde sídlí a jak je velká.
- **Rozsah adresy** hledá jen sídla, ne provozovny. U restaurací a obchodů proto málokdy trefí provozovatele; hodí se spíš na kanceláře a dílny. S ulicí a obcí („Slapská Beroun“) vypíše adresy s počtem subjektů. Pak volej znovu s parametrem `adresa` přesně v tom tvaru, jaký nástroj vrátil; `dotaz` je povinný i tady, ale ignoruje se.
- **Zkratky v adrese** hledej zkráceně: „Husovo nám“ najde „Husovo nám. 39/26“ i „Husovo náměstí 175“, celé „náměstí“ jen druhý tvar. Stejně „tř“ a „nábř“.
- Nejvíc je 30 řádků na jedno volání, stránkovat nejde. Když je adres víc, upřesni ulici.
- **Rozsah bydliste** na hledání zákazníků nepoužívej. Ukazuje, kde lidé bydlí.

## Slepé uličky

- **Adresa s desítkami firem** je virtuální sídlo. O tom, kde firma podniká, neříká nic.
- **Starý záznam v katalogu.** Podnik mohl zavřít nebo změnit provozovatele. Ověř, že firma žije a že provozovna je v profilu mezi aktivními.
- **Franšíza a řetězec.** O věrnostním programu ve McDonald’s v Berouně nerozhoduje jednatel s.r.o., která pobočku provozuje. Vyřaď, nebo označ.
- **Jmenovci.** Dvě osoby stejného jména spojuj jen přes `id` z profilu, nikdy podle jména.
