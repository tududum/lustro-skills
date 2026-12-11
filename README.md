# Lustro skilly

Skilly, se kterými váš AI asistent využije [Lustro.cz](https://lustro.cz) k práci, ne jen k dotazům. Lustro spojuje veřejné rejstříky o českých firmách do jednoho profilu a asistent v něm čte přes MCP.

## Najdi zákazníky

Řeknete, co prodáváte a komu. Asistent najde firmy, v Lustru ověří, kdo je provozuje a kdo v nich rozhoduje, a vrátí krátký seznam s důvodem, proč začít zrovna u nich.

Vznikl z vlastní potřeby. Hledali jsme restaurace a kavárny kolem Berouna pro aplikaci na věrnostní body a stačilo napsat:

> Dělám appku na věrnostní body pro restaurace a kavárny. Najdi mi firmy v okolí Berouna, kterým bych to mohl nabídnout, ideálně kde je jednatel mezi 20 a 40 lety.

Další příklady:

> Prodáváme telematiku do firemních aut. Dej mi osm menších stavebních firem na Plzeňsku, které mají víc dodávek.

> Tohle jsou moji tři nejlepší zákazníci: … Najdi mi v Jihomoravském kraji podobné.

> Jsme subdodavatel elektroinstalací. Kdo teď staví pro města na Vysočině?

U každé firmy dostanete odkaz na její profil, důvod, jméno toho, kdo rozhoduje, hospodaření ze závěrek, cestu ke kontaktu a upozornění, když je na co si dát pozor. Kde čísla chybí, asistent nabídne finanční analýzu: za pár kreditů zjistíte, kdo má peníze na investici a kdo je v zisku, a seznam se podle toho přeřadí.

### Co od něj nečekejte

- **Úplný seznam.** Skill vybírá firmy v Lustru podle oboru, živnosti a místa a doplňuje je z webu. Dá vám dobrý výběr, ne všechny firmy v oboru.
- **Hromadnou databázi kontaktů.** Zakazují ji [podmínky Lustra](https://lustro.cz/obchodni-podminky#cl-13) a k prodeji stejně nevede.
- **Rozesílku e-mailů.** Obchodní nabídka e-mailem nebo SMS potřebuje v Česku předchozí souhlas, i když píšete firmě. Skill vám to připomene a pomůže s návštěvou, dopisem nebo hovorem.

## Instalace

Potřebujete [předplatné Lustra](https://lustro.cz) (Premium) a asistenta, který umí skilly a vyhledávání na webu.

### Claude (web, desktop, mobil)

1. Připojte Lustro podle návodu na [lustro.cz/ai-asistenti](https://lustro.cz/ai-asistenti).
2. Stáhněte `najdi-zakazniky.zip` z [posledního vydání](https://github.com/tududum/lustro-skills/releases/latest).
3. Nahrajte ho v Claudovi: **Customize → Skills → + → Create skill → Upload a skill**. V novějším rozložení je to **Plugins → Add → Upload plugin**. Když nahrání nevidíte, zapněte v **Settings → Capabilities** spouštění kódu.

### Claude Code

```
/plugin marketplace add tududum/lustro-skills
/plugin install lustro@lustro
```

Plugin Lustro rovnou připojí. Přihlaste se přes `/mcp`.

### Jiný asistent

Skill je obyčejný Markdown ve formátu [Agent Skills](https://agentskills.io). Zkopírujte složku `plugins/lustro/skills/najdi-zakazniky` tam, odkud váš asistent skilly čte, a připojte MCP server `https://lustro.cz/mcp`.

## Data a soukromí

Asistent pracuje pod vaším účtem v Lustru a data zpracovává jeho poskytovatel podle svých podmínek. Jednatelé a živnostníci jsou lidé, proto skill do výstupu nedává rok narození ani bydliště a nevybírá podle původu nebo občanství. Za to, jak se seznamem naložíte, odpovídáte vy. Pravidla s odkazy na zdroje jsou v [osloveni.md](plugins/lustro/skills/najdi-zakazniky/references/osloveni.md); nenahrazují právní radu.

## Úpravy

Skill si klidně přizpůsobte svému oboru. Nejvíc se vyplatí doplnit [signaly.md](plugins/lustro/skills/najdi-zakazniky/references/signaly.md) o to, podle čeho poznáte svého dobrého zákazníka. Nápady a opravy posílejte jako issue nebo pull request.

Testovací zadání jsou ve složce `evals/` u skillu. Při změně zvedněte `version` v `plugins/lustro/.claude-plugin/plugin.json`, jinak ji uživatelé pluginu nedostanou.

## Licence

[MIT](LICENSE). Název a značka Lustro pod licenci nespadají.
