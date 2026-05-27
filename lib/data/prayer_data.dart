// lib/data/prayer_data.dart
//
// Complete liturgical content for all 4 prayers, taken verbatim from the
// uploaded Agpeya_app.docx document.

enum SectionType {
  prayerTitle,
  subtitle,
  body,
  response,
  greek,
  halleluja,
}

class PrayerSection {
  final SectionType type;
  final String text;
  const PrayerSection({required this.type, required this.text});
}

class Prayer {
  final String id;
  final String title;
  final String subtitle;
  final String timeLabel;
  final List<PrayerSection> sections;
  const Prayer({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.sections,
  });
}

// ─── SHARED BLOCKS ────────────────────────────────────────────────────────────

const List<PrayerSection> _tacksagelse = [
  PrayerSection(type: SectionType.subtitle, text: 'Tacksägelsebön'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Låt oss tacka Honom som skapade allt gott, den barmhärtige Guden, Fadern till vår Herre, Gud och Frälsare, Jesus Kristus. Ty Han har överskylt oss, bistått oss, bevarat oss, tagit emot oss till sig, haft medömkan med oss, stöttat oss och fört oss fram till denna stund. Låt oss också be Honom, Herren vår Gud, Pantokrator, att bevara oss denna heliga dag och alla våra livsdagar i all frid.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'O Mästare, Herre, Gud Pantokrator, Fadern till vår Herre, Gud och Frälsare Jesus Kristus, vi tackar Dig för allt, för allting skull och i allt, ty Du har överskylt oss, bistått oss, bevarat oss, tagit emot oss till Dig, haft medömkan med oss, stöttat oss och fört oss till denna stund. Därför ber och söker vi Din godhet, Du människoälskande, skänk oss att fullborda denna heliga dag och alla våra livsdagar i all frid och med din fruktan.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'All avund, all frestelse, allt Satans verk, onda människors anslag och fienders uppresning, de dolda och de uppenbara, ta bort dem från oss, från hela Ditt folk och från denna heliga plats som är Din. Men det som är gott och nyttigt, förse oss med det; ty det är Du som har gett oss makt att trampa på ormar och skorpioner och på all fiendens kraft. Och led oss inte in i frestelse, utan rädda oss från det onda, genom nåden, välviljan och människokärleken hos Din enfödde Son, vår Herre, Gud och Frälsare Jesus Kristus. Genom vilken tillkommer Dig äran, värdigheten, makten och tillbedjan, med Honom och den Helige Ande, Livgivaren, som är av samma väsen som Du, nu och alltid och i evigheternas evigheter. Amen.',
  ),
];

const List<PrayerSection> _psalm50 = [
  PrayerSection(type: SectionType.subtitle, text: 'Psalm 50'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Förbarma Dig över mig, o Gud, i Din stora barmhärtighet, utplåna min överträdelse i Din stora välvilja. Två mig väl från min missgärning och rena mig från min synd. Ty jag känner min missgärning, och min synd är alltid inför mig. Mot Dig allena har jag syndat och gjort det som är ont inför dig, på det att Du må finnas rättfärdig i Dina ord och segra när Du dömer.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'Ty se, i synd är jag född, och i synd har min moder burit mig. Ty se, du har älskat sanning, det dolda och hemliga i din vishet har du uppenbarat för mig. Bestänk mig med isop, så blir jag ren, tvätta mig, så blir jag vitare än snö. Låt mig höra fröjd och glädje; de ben som var förnedrade skall jubla. Vänd bort ditt ansikte från mina synder och utplåna alla mina missgärningar.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'Skapa i mig, Gud, ett rent hjärta och förnya en rätt ande i mitt innersta. Förkasta mig inte från ditt ansikte och ta inte din helige Ande ifrån mig. Ge mig åter att få fröjdas över Din frälsning och stärk mig med en ande som leder. Då skall jag lära överträdarna Dina vägar, och de ogudaktiga ska omvända sig till Dig.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'Rädda mig från blodskulden, o Gud, min frälsnings Gud, så skall min tunga jubla över Din rättfärdighet. Herre, öppna mina läppar, så skall min mun förkunna ditt lov. Ty hade Du önskat offer, skulle jag ha givit Dig det, men du har ingen glädje i brännoffer. Ett offer åt Gud är en förkrossad ande, ett förkrossat och ödmjukt hjärta skall du Gud inte förakta. Gör väl mot Sion, o Herre, bygg upp Jerusalems murar. Då skall du behaga i rättfärdighetens offer, offergåvor och brännoffer; då skall de offra tjurar på ditt altare.',
  ),
  PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),
];

const List<PrayerSection> _avslutning = [
  PrayerSection(type: SectionType.subtitle, text: 'Avslutning'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Förbarma dig över oss, Gud, och åter förbarma dig över oss. Du som i all tid och varje stund tillbes och förhärligas i himmelen och på jorden. Kristus, vår gode Gud, stor i långmodighet, rik i barmhärtighet och överflödande av medömkan; som älskar den rättfärdige och har förbarmande med alla syndare, bland vilka jag är den främste. Som inte önskar syndarens död, utan att han vänder om och lever; du som kallar alla till frälsning med löftet om de kommande goda gåvor.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'Herre, mottag våra böner i denna stund och i varje stund. Lätta våra liv och led oss att handla enligt dina bud. Helga våra själar, rena våra kroppar, rätta våra tankar, rena våra avsikter, hela våra sjukdomar och förlåt oss våra synder; och rädda oss från varje ond sorg och från hjärtats smärta. Omgiv oss med dina heliga änglar, så att vi, bevarade och ledda av deras härskaror, må nå fram till trons enhet och till kunskapen om din ogripbara och obegränsade härlighet. Ty Du är välsignad till evighet. Amen.',
  ),
];

const List<PrayerSection> _trisagion = [
  PrayerSection(type: SectionType.subtitle, text: 'Trisagion – Trehelighetsshymn'),
  PrayerSection(type: SectionType.response,
      text: 'Helige Gud, Helige Starke, Helige Odödlige, som föddes av Jungfrun, förbarma dig över oss.'),
  PrayerSection(type: SectionType.response,
      text: 'Helige Gud, Helige Starke, Helige Odödlige, som korsfästes för vår skull, förbarma dig över oss.'),
  PrayerSection(type: SectionType.response,
      text: 'Helige Gud, Helige Starke, Helige Odödlige, som uppstod från de döda och uppsteg till himlarna, förbarma dig över oss.'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Förhärligad är Fadern och Sonen och den helige Ande, nu och alltid och i evigheternas evighet. Amen. Heliga Treenighet, förbarma dig över oss. Heliga Treenighet, förbarma dig över oss. Heliga Treenighet, förbarma dig över oss. Herre, förlåt oss våra synder. Herre, förlåt oss våra överträdelser. Herre, förlåt oss våra missgärningar.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'Herre, besök de sjuka bland ditt folk, hela dem för ditt heliga namns skull. Våra fäder och bröder som har avsomnat, Herre, giv deras själar vila. Du som är utan synd, Herre, förbarma dig över oss. Du som är utan synd, Herre, hjälp oss och mottag våra böner. Ty dig tillhör härligheten, makten och den Treeniga heligheten. Herre, förbarma dig, Herre, förbarma dig, Herre, välsigna. Amen.',
  ),
  PrayerSection(type: SectionType.body, text: 'Låt oss värdigas tacksägelse: "Fader Vår…"'),
];

const List<PrayerSection> _hellDig = [
  PrayerSection(type: SectionType.subtitle, text: 'Hell dig'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Hell dig! Vi ber dig, o heliga, full av härlighet, den ständiga Jungfrun, Gudaföderskan, Kristi Moder, lyft upp våra böner till din älskade Son för att Han må förlåta oss våra synder. Hell dig, du som för oss födde det Sanna Ljuset, Kristus vår Gud; o heliga Jungfru, be till Herren för vår skull att Han må göra barmhärtighet mot våra själar och förlåta våra synder.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'O Jungfru Maria, Gudaföderska, den heliga och den trofasta förebedjerskan för människosläktet, stå i förbön för oss inför Kristus, Honom som du födde, så att Han skänker oss förlåtelse för våra synder. Hell dig, o Jungfru, sanna drottningen. Hell dig, vår mänsklighets stolthet, som födde oss Immanuel. Vi ber dig: kom ihåg oss, o trofasta förebedjerska, inför vår Herre Jesus Kristus, att Han må förlåta våra synder.',
  ),
];

const List<PrayerSection> _trosbekannelse = [
  PrayerSection(type: SectionType.subtitle, text: 'Inledning till Trosbekännelsen'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Vi upphöjer dig, o Moder till det Sanna ljuset, och vi ärar dig, o heliga Jungfru, Gudaföderskan, ty du födde till oss världens Frälsare. Han kom och frälste våra själar. Ära åt dig, o vår Mästare och vår Konung Kristus, apostlarnas stolthet, martyrernas krona, de rättfärdigas glädje, kyrkornas fasthet, syndernas förlåtelse. Vi förkunnar den heliga Treenigheten, en gudom, som vi tillber och förhärligar. Herre, förbarma dig. Herre, förbarma dig. Herre, välsigna. Amen.',
  ),
  PrayerSection(type: SectionType.subtitle, text: 'Den Ortodoxa Tron – Trosbekännelsen'),
  PrayerSection(
    type: SectionType.body,
    text:
        'I sanning tror vi på en enda Gud, Gud Fadern, Pantokrator (Allhärskaren), skapare av himmel och jord, av allt synligt och osynligt. Vi tror på en enda Herre, Jesus Kristus, Guds enfödde Son, född av Fadern före alla evigheter; ljus av ljus, sann Gud av sann Gud; född och inte skapad; av samma väsen som Fadern, genom vilken allt blev till.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'För oss människor och för vår frälsnings skull steg Han ner från himlen och blev kött av den Helige Ande och av Jungfrun Maria och blev människa. För vår skull blev han korsfäst under Pontius Pilatus, led och blev begravd, och på tredje dagen uppstod han från de döda enligt skrifterna, och steg upp till himlen och sitter på Faderns högra sida. Och han skall återkomma i sin härlighet för att döma levande och döda, och hans rike skall aldrig ta slut.',
  ),
  PrayerSection(
    type: SectionType.body,
    text:
        'Ja, vi tror på den Helige Ande, Herren, Livgivaren, som utgår av Fadern. Vi tillber och förhärligar honom tillsammans med Fadern och Sonen, och som talade genom profeterna. Och på en enda, helig, allmännelig och apostolisk kyrka. Vi bekänner ett enda dop till syndernas förlåtelse och förväntar på de dödas uppståndelse och den tillkommande världens liv. Amen.',
  ),
  PrayerSection(type: SectionType.subtitle, text: 'Helig, Helig, Helig'),
  PrayerSection(
    type: SectionType.body,
    text:
        'Helig, helig, helig är Herren Sebaot. Himlen och jorden är fulla av din härlighet och ära. Förbarma dig över oss, Gud Fader, Pantokrator. Heliga Treenighet, förbarma dig över oss. Herre, krafternas God, var med oss, ty det finns ingen annan hjälpare för oss i vår nöd och vårt trångmål utom du. Avlös, förlåt och benåda oss, o Gud, för våra synder: dem vi har begått med vår vilja och dem vi har begått utan vår vilja, dem vi gjort med vetskap och dem vi gjort utan vetskap, de dolda och de uppenbara. Herre, förlåt oss dessa för ditt heliga namns skull.',
  ),
  PrayerSection(type: SectionType.body, text: '"Fader vår…"'),
];

// ─── PRAYER 1: MORGONBÖNEN ────────────────────────────────────────────────────

const Prayer morgonbonen = Prayer(
  id: 'morgon',
  title: 'Morgonbönen',
  subtitle: 'Första timmen',
  timeLabel: '06:00',
  sections: [
    PrayerSection(type: SectionType.prayerTitle, text: 'Morgonbönen\nFörsta timmen'),
    ..._tacksagelse,
    ..._psalm50,

    PrayerSection(type: SectionType.subtitle, text: 'Inledande böner'),
    PrayerSection(type: SectionType.response, text: 'Kom, låt oss knäfalla; kom, låt oss be till Kristus, vår Gud.'),
    PrayerSection(type: SectionType.response, text: 'Kom, låt oss knäfalla; kom, låt oss bönfalla Kristus, vår Konung.'),
    PrayerSection(type: SectionType.response, text: 'Kom, låt oss knäfalla; kom, låt oss åkalla Kristus, vår Frälsare.'),
    PrayerSection(type: SectionType.body,
        text: 'O vår Herre Jesus Kristus, Guds Ord, vår Gud, genom den heliga Marias och alla dina helgons förböner, bevara oss och ge oss en god början.'),
    PrayerSection(type: SectionType.response, text: 'Förbarma dig över oss enligt din vilja för evigt.'),
    PrayerSection(type: SectionType.body,
        text: 'Natten har passerat. Vi tackar dig, o Herre, och vi ber dig att bevara oss denna dag utan synd och rädda oss.'),

    PrayerSection(type: SectionType.subtitle, text: 'Från Kyrkans Tro'),
    PrayerSection(type: SectionType.body,
        text: 'En är Gud, allas Fader. En är hans Son, Jesus Kristus, Ordet, som tog kött, dog och uppstod från de döda på den tredje dagen och uppreste oss med sig. En är den Helige Ande, Tröstaren, en i sin hypostas, som utgår av Fadern, som renar hela skapelsen och lär oss att knäfalla inför den heliga Treenigheten, en gudomlighet och ett väsen. Vi prisar Honom och välsignar Honom i evighet. Amen.'),

    PrayerSection(type: SectionType.subtitle, text: 'Efesierbrevet 4:1–5'),
    PrayerSection(type: SectionType.body,
        text: 'Så förmanar jag nu er, jag som är en fånge i Herren, att vandra värdigt den kallelse, varmed ni har blivit kallade, med all hjärtats ödmjukhet och saktmodighet, med långmodighet och fördragande varandra i kärlek. Var ivriga att bevara Andens enhet genom fridens fullkomliga band, så att ni skall vara en kropp och en Ande, såsom ni också har blivit kallade till hoppet i den enda kallelsen: en Herre, en tro, ett dop.'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 1'),
    PrayerSection(type: SectionType.body,
        text: 'Salig är den man som inte vandrar efter de ogudaktigas råd, inte står på syndares väg och inte sitter i de hånfullas råd. Men i Herrens lag är hans vilja, och hans lag begrundar han dag och natt. Han är som ett träd planterat vid vattenbäckar, som bär sin frukt i sin tid och vars blad inte vissnar, och allt vad han gör lyckas väl. Så är det inte med de ogudaktiga; inte så. De är som agnar som vinden skingrar från jordens yta. Därför ska de ogudaktiga inte bestå i domen, inte syndarna i de rättfärdigas församling, ty Herren känner de rättfärdigas väg, men de ogudaktigas väg förgås.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 2'),
    PrayerSection(type: SectionType.body,
        text: 'Varför är hednafolken i uppror, och varför tänker folken tomma tankar? Jordens kungar reser sig, och furstarna rådslår tillsammans mot Herren och mot hans Smorde och säger: "Låt oss slita sönder deras band och kasta av oss deras ok". Han som tronar i himlen ler; Herren gör narr av dem. Sedan talar han till dem i sin vrede och förskräcker dem i sin harm: "Jag har insatt min Kung på Sion, mitt heliga berg". Jag vill förkunna Herrens beslut: Han sade till mig: "Du är min Son, i dag har jag fött dig. Be mig, så ger jag dig hednafolken till arvedel och jordens ändar till egendom. Du ska valla dem med järnspira; du ska krossa dem som ett lerkärl". Så ta nu förstånd, ni kungar; ta varning, ni domare på jorden! Tjäna Herren med fruktan och gläd er i Honom med bävan. "Tag emot tuktan, så att Herren inte vredgas och ni går förlorade bort från den rätta vägen, ty hans vrede kan snabbt blossa upp. Saliga är alla som förtröstar på Honom."'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 3'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, varför förökas de som bedrövar mig? Många reser sig mot mig, många säger till min själ: "Det finns ingen frälsning för honom hos hans Gud". Men du, Herre, är min seger, min ära och den som lyfter mitt huvud. Jag ropade till Herren med min röst, och Han svarade mig från sitt heliga berg. Jag lade mig ner och somnade; jag vaknade, ty Herren uppehåller mig. Jag fruktar inte tiotusen man som omringar mig från alla håll och reser sig mot mig. Res dig, Herre! Fräls mig, min Gud! Du slog alla som utan skäl var mina fiender; du krossade syndarnas tänder. Frälsningen tillhör Herren, och över Hans folk är Hans välsignelse.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 4'),
    PrayerSection(type: SectionType.body,
        text: 'Svara mig när jag ropar, du min rättfärdighets Gud! I nöden befriade du mig. Förbarma dig över mig och hör min bön. Ni människors barn, hur länge ska era hjärtan vara förhärdade? Hur länge ska ni älska tomhet och jaga efter lögn? Vet att Herren har gjort sin Helige underbar; Herren hör mig när jag ropar till Honom. Vredgas, men synda inte; det ni säger i era hjärtan, ångra det på era bäddar. Bär fram rättfärdighetens offer och förtrösta på Herren. Många säger: "Vem ska visa oss det goda?" Ditt ansiktes ljus har lyst över oss, Herre. Du har lagt glädje i mitt hjärta, större än när deras vete, vin och olja förökas. I frid lägger jag mig ner och somnar, ty du ensam, Herre, låter mig bo i hopp.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 5'),
    PrayerSection(type: SectionType.body,
        text: 'Lyssna, Herre, till mina ord och hör mitt rop; ge akt på min böns röst, min kung och min Gud, ty till dig ber jag. Herre, om morgonen hör du min röst, om morgonen står jag inför dig och du ser mig. Ty du är inte en Gud som vill ha överträdelse, den onde får inte bo hos dig, och de som bryter mot lagen kan inte bestå inför dina ögon; du hatar alla som gör överträdelse och förgör alla som talar lögn, blodtörstiga och svekfulla människor avskyr Herren. Men jag får gå in i ditt hus genom din stora barmhärtighet, jag tillber i fruktan inför ditt heliga tempel. Led mig, Herre, i din rättfärdighet för mina fienders skull, gör din väg lätt framför mig. Ty i deras mun finns ingen sanning, deras hjärta är tomhet, deras strupe är en öppen grav, med sina tungor talar de svek. Döm dem, Gud, låt dem falla genom sina egna anslag, utrota dem för deras stora ogudaktighet, ty de har väckt din vrede, Herre. Men låt alla som förtröstar på dig glädjas; för evigt ska de jubla, och du ska bo i dem. Låt dem som älskar ditt namn berömma sig i dig. Ty du välsignar den rättfärdige, Herre, som med en sköld av välbehag kröner du oss.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 6'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, tillrättavisa mig inte i din vrede och tukta mig inte i din harm. Förbarma dig över mig, Herre, ty jag är svag. Hela mig Herre, ty mina ben är skakade och min själ är djupt oroad. Men du, Herre – hur länge? Vänd åter och rädda min själ, ge mig liv för din barmhärtighets skull. Ty i döden finns ingen som minns dig, och i dödsriket finns ingen som bekänner dig. Jag är trött av mitt suckande; varje natt dränker jag min bädd och vattnar min säng med mina tårar. Mitt öga har grumlats av sorg och åldrats bland alla mina fiender. Gå bort från mig, alla ni som gör överträdelse, ty Herren har hört rösten av mitt gråtande. Herren har hört min åkallan, Herren har tagit emot min bön. Låt alla mina fiender komma på skam och bli djupt förskräckta; låt dem vända tillbaka och komma på skam med hast.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 8'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, vår Herre, hur underbart är inte ditt namn på hela jorden! Ditt majestät är upphöjt över himlarna. Från barns och spädbarns mun har du gjort till en lovsång åt dig, för dina ovänners skull, till att förinta ovän och hämnare. När jag ser himlarna, dina fingrars verk, månen och stjärnorna, det som du har grundlagt, vad är då en människa, eftersom du minns henne, eller en människoson att besöka honom? Du lät honom vara ringare än änglarna, med härlighet och ära krönte du honom. Du ställde honom över dina händers verk, allt lade du under hans fötter: får och all boskap, också markens hjordar, himlens fåglar och fiskarna i havet, de som färdas längs havens vägar. Herre, vår Herre, hur underbart är inte ditt namn på hela jorden!'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 11'),
    PrayerSection(type: SectionType.body,
        text: 'Rädda mig, Herre, ty det finns ingen rättfärdig, ty sanningen har minskat bland människors barn. Var och en talar tomma ord till sin nästa, svekfulla läppar talar med dubbelt hjärta. Må Herren förgöra alla svekfulla läppar och den stora tungan, dem som säger: "Låt oss visa vår tungas makt, våra läppar är med oss, vem är vår Herre?" "För de fattigas lidande och de betrycktas suckande skall jag nu stå upp", säger Herren, "jag ska göra frälsningen öppen." Herrens ord är rena ord, silver luttrat i eld, prövat i jorden, sju gånger renat. Du, Herre, skall beskydda oss och bevara oss från detta släkte till evig tid. De gudlösa kretsar omkring; i din upphöjdhet har du förlängt människors barns ålder.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 12'),
    PrayerSection(type: SectionType.body,
        text: 'Hur länge, Herre, skall du alldeles glömma mig? Hur länge skall du vända ditt ansikte ifrån mig? Hur länge skall jag lägga råd i min själ, vånda i mitt hjärta om dagen? Hur länge skall min fiende vara upphöjd över mig? Se till mig, hör mig, o Herre, min Gud; upplys mina ögon så att jag inte somnar in i döden, så att inte min fiende säger: "Jag har övervunnit honom." De som plågar mig skall jubla om jag vacklar. Men jag förtröstar på din barmhärtighet, mitt hjärta skall jubla över din frälsning. Jag skall lova Herren som har gjort gott mot mig och lovsjunga Herrens, den Högstes, namn.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 14'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, vem får bo i ditt tält, och vem får vistas på ditt heliga berg? Den som har vandrat oförvitligt och handlat rättfärdigt, den som har talat sanning i sitt hjärta, den som inte burit svek på sin tunga eller gjort sin nästa ont och inte låter förtal drabba sin granne. Den som gör ont är föraktlig inför honom, men den som fruktar Herren ärar han, den som inte bryter eden mot sin nästa. Han har inte lånat ut pengar mot ränta eller tagit mutor mot oskyldiga; den som handlar så står fast till evig tid.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 15'),
    PrayerSection(type: SectionType.body,
        text: 'Bevara mig, Herre, ty till dig har jag satt mitt hopp. Jag har sagt till Herren: "Du är min Herre, du behöver inte mitt goda." Till hans heliga som är i hans jord, i dem har Han förhärligat hela sin vilja. Många plågor drabbar dem som skyndar efter en annan gud. Aldrig skall jag ta del i deras blodiga möten eller ta deras namn på mina läppar. Herren är min arvedel och min del i bägaren, du är den som återställer mitt arv. En ljuvlig lott har blivit utmätt åt mig, ja, mitt arv är mig ljuvligt. Jag välsignar Herren som har gett mig förstånd, och mina njurar varnar mig på nätterna. Jag har alltid Herren för mina ögon, ty han står vid min högra sida för att jag inte skall vackla. Därför fröjdar sig mitt hjärta och jublar min tunga. Dessutom bor min kropp i hopp. Ty du skall inte lämna min själ åt dödsriket eller låta din Helige få möta förgängelsen. Du har visat mig livets vägar, du skall uppfylla mig med glädje med ditt ansikte. Vid din högra sida finns ljuvlighet för evigt.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 18'),
    PrayerSection(type: SectionType.body,
        text: 'Himlarna talar om Guds härlighet, fästet förkunnar hans händers verk. Dag bär bud till dag och natt bär kunskap till natt. Det finns inte tal eller ord vars röst inte hörs. Över hela jorden nådde deras röst och till världens ändar deras ord. I solen har han satt sitt tält. Den liknar en brudgum som kommer ur sin kammare, den skall jubla som en kämpe åt att löpa sin bana. Från himlens högsta punkt går den ut och dess bana för till himlens högsta punkt; ingen finns som undgår dess hetta. Herrens lag är felfri och omvänder själar, Herrens vittnesbörd står fast och det ger vishet åt barnen. Herrens stadgar är rätta och gläder hjärtat, Herrens bud är klart och ger ljus åt ögonen. Herrens fruktan är ren och förblir i evigheters evighet, Herrens domslut är sanna och rättvisa. De är bättre än guld och dyrbara stenar och sötare än honung och honungskaka. Din tjänare bevarar dem; att bevara dem ger stor lön. Vem kan märka sina oavsiktliga fel? Rena mig, Herre, från de dolda synderna och bevara din tjänare från främlingar. Om de inte får makten över mig blir jag felfri och renad från stor synd. Må alla min muns ord och mitt hjärtas tanke vara välbehagliga inför dig för alltid, Herre, min hjälp och min frälsare.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 24'),
    PrayerSection(type: SectionType.body,
        text: 'Till dig, Herre, har jag lyft min själ, min Gud; på dig förtröstar jag, låt mig inte komma på skam för evigt, låt inte mina fiender håna mig. Ty alla som väntar på dig får inte komma på skam; må skammen drabba alla som gör överträdelse utan skäl. Herre, låt mig känna dina vägar, lär mig dina stigar. Led mig till din sanning och lär mig, ty du är Gud, min frälsare, och jag har väntat på dig hela dagen. Kom ihåg din välvilja och din barmhärtighet, Herre, för de har bestått från evighet. Kom inte ihåg mina ungdomssynder och min okunnighet; kom ihåg mig med din barmhärtighet för din godhets skull, Herre. Herren är god och rättfärdig, därför vägleder han dem som syndar på vägen. Han skall vägleda de milda i domen och lära de milda sina vägar. Alla Herrens vägar är barmhärtighet och sanning för dem som söker hans förbund och hans vittnesbörd. För ditt namns skull, Herre, förlåt min synd, ty den är stor.'),
    PrayerSection(type: SectionType.body,
        text: 'Vem är den människa som fruktar Herren? Honom skall Herren vägleda i den väg som Han har utvalt. Hans själ skall bo i det goda, och hans avkomma skall ärva jorden. Herren är styrka för dem som fruktar honom, och Herrens namn är för hans fromma; för dem uppenbarar han sitt förbund. Mina ögon är alltid vända till Herren, ty han drar mina fötter ur snaran. Se på mig och förbarma dig över mig, jag är ett ensamt barn och fattig. Mitt hjärtas sorger har förökats; ta mig ut ur min nöd. Se min förnedring och min möda och förlåt mig alla mina synder. Se alla mina fiender! De har förökats, de hatar mig utan orsak. Bevara min själ och rädda mig; jag ska inte komma på skam, för jag förtröstar på dig. Oskyldiga och uppriktiga har hållit sig till mig, ty jag har väntat på dig, Herre. Gud, rädda Israel från all dess nöd.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 26'),
    PrayerSection(type: SectionType.body,
        text: 'Herren är mitt ljus och min frälsare, vem skulle jag frukta? Herren är mitt livs försvarare, för vem skulle jag vara rädd? De onda kom emot mig för att äta mitt kött, men mina plågare och fiender snubblade och föll. Om en här ställer upp mot mig, så fruktar ändå inte mitt hjärta; om krig bryter ut mot mig känner jag mig ändå trygg. Ett enda har jag begärt av Herren, ett enda skall jag söka: att bo i Herrens hus alla mitt livs dagar, att se Herrens ljuvlighet och begrunda hans heliga tempel. Ty han gömde mig i sin boning på nödens dag. Han överskylde mig i sitt tält, på en klippa upphöjde han mig. Ja, se, han har upphöjt mitt huvud över mina fiender; jag har vandrat omkring och i hans tält framburit jublets offer, jag prisar och lovar Herren.'),
    PrayerSection(type: SectionType.body,
        text: 'Lyssna, Herre, till det rop jag höjer, förbarma dig över mig och hör mig. Till dig har mitt hjärta sagt: "Jag har sökt ditt ansikte"; ditt ansikte, Herre, vill jag söka. Vänd inte bort ditt ansikte från mig, vänd dig inte från din tjänare i vrede; bli min hjälpare, överge mig inte och förkasta mig inte, Gud, min frälsare. Ty min far och min mor har övergett mig, men Herren har tagit sig an mig. Lär mig, Herre, din väg och vägled mig på en rätt stig för mina fienders skull. Överlämna mig inte till mina fienders händer, ty falska vittnen har trätt upp mot mig, och falskheten har ljugit mot sig själv. Jag litar på att jag får se Herrens goda i de levandes land. Vänta på Herren, var stark och må ditt hjärta vara frimodigt. Ja, vänta på Herren.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 62'),
    PrayerSection(type: SectionType.body,
        text: 'Gud, min Gud, tidigt kommer jag till dig; min själ har törstat efter dig, ständigt längtar min kropp djupt efter dig i ett kargt, väglöst och vattenlöst land. Så har jag visat mig för dig i helgedomen för att se din makt och din härlighet. Ty din barmhärtighet är bättre än liv, mina läppar skall lova dig. Så skall jag prisa dig under mitt liv, i ditt namn skall jag lyfta mina händer. Må min själ bli mättad av märg och fett, och med jublande läppar skall min mun lovprisa ditt namn. När jag minns dig på min bädd och i gryningen begrundar jag dig. Ty du har blivit min hjälpare, och i skydd av dina vingar skall jag jubla. Min själ håller sig intill dig, din högra hand har fattat mig. Men de som vill ta mitt liv och förgöra det, de skall gå in i jordens nedersta djup; de skall lämnas i svärdets händer, de skall bli byte för rävar. Men kungen skall glädja sig i Gud; var och en som svär vid honom skall bli prisad, för munnarna på dem som talar orätt skall stoppas.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 66'),
    PrayerSection(type: SectionType.body,
        text: 'Må Gud vara oss välvillig, välsigna oss och visa sitt ansikte för oss. Låt din väg bli känd över hela jorden, bland alla hedningar din frälsning. Må folken bekänna dig, o Gud, alla folk bekänna dig. Må folken glädja sig och jubla, ty du skall döma folken med rättvisa och leda folken på jorden. Må folken bekänna dig, o Gud, alla folk bekänna dig. Jorden har givit sin gröda, må Gud, vår Gud, välsigna oss. Må Gud välsigna oss, och alla jordens ändar frukta honom.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 69'),
    PrayerSection(type: SectionType.body,
        text: 'Gud, vänd dig till min hjälp; Herre, skynda till min hjälp. Må de alla komma på skam och blygas, de som är ute efter min själ. Må de vika tillbaka och blygas, som önskar mig ont; må de genast vika tillbaka i sin skam, de som säger till mig: "Rätt åt dig, rätt åt dig." Må alla de som söker dig jubla och glädja sig över dig, och de som älskar din frälsning må alltid säga: "Högt prisad är Gud." Men jag är fattig och arm, Gud hjälp mig. Du är min hjälpare och räddare, Herre, dröj inte.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 112'),
    PrayerSection(type: SectionType.body,
        text: 'Lova Herren, ni unga, lova Herrens namn. Välsignat vare Herrens namn från nu och till evigt. Från soluppgång till solnedgång prisa Herrens namn. Herren är upphöjd över alla folk, över himlarna hans ära. Vem är som Herren, vår Gud, han som bor i höjden och ser på de ödmjuka i himlen och på jorden, han reser den arma upp ur stoftet och lyfter den betryckte från askhögen för att sätta honom bland hans folks furstar, han som låter den ofruktsamma bo i huset som en lycklig mor, omgiven av barn.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 142'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, hör min bön, lyssna till min åkallan i din sanning, hör mig i din rättvisa. Gå inte till doms med din tjänare, ty inför dig skall inget levande räknas rättfärdigt. Ty fienden har förföljt min själ, han förödmjukade mitt liv till jorden, han satte mig i mörkret som de som varit döda i evigheter. Min ande misströstade inom mig, mitt hjärta bekymrades inom mig. Jag minns de dagar som gått, och jag begrundar alla dina gärningar; på dina händers verk begrundar jag. Jag sträckte ut mina händer mot dig, min själ var som vattenlös mark. Herre, skynda att svara mig, för min ande håller på att förgås, vänd inte ditt ansikte från mig så att jag blir lik dem som går ned i avgrunden.'),
    PrayerSection(type: SectionType.body,
        text: 'Låt mig på morgonen få höra om din barmhärtighet, för jag förtröstar på dig. Herre, lär mig känna den väg jag skall gå, ty till dig har jag lyft min själ. Rädda mig från mina fiender, Herre, ty till dig har jag tagit min tillflykt. Lär mig att göra din vilja, ty du är min Gud, din helige ande skall vägleda mig på en rak väg. För ditt namns skull, Herre, ge mig liv. I din rättfärdighet för du min själ ut ur nöden. Och i din barmhärtighet skall du utplåna mina fiender och förgöra alla som plågar min själ, ty jag är din tjänare.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Evangelium enligt Johannes (1:1–17)'),
    PrayerSection(type: SectionType.body,
        text: 'I begynnelsen var Ordet, och Ordet var hos Gud, och Ordet var Gud. Han var i begynnelsen hos Gud. Genom honom har allt blivit till, och utan honom har inget blivit till som är till. I honom var liv, och livet var människornas ljus. Och ljuset lyser i mörkret, och mörkret har inte övervunnit det. En man trädde fram, sänd av Gud; hans namn var Johannes. Han kom som ett vittne för att vittna om ljuset, för att alla skulle komma till tro genom honom. Själv var han inte ljuset, men han kom för att vittna om ljuset. Detta var det sanna ljuset, som upplyser varje människa som kommer till världen.'),
    PrayerSection(type: SectionType.body,
        text: 'Han var i världen, och världen hade blivit till genom honom, och världen kände honom inte. Han kom till sitt eget, och hans egna tog inte emot honom. Men åt alla som tog emot honom gav han rätt att bli Guds barn, åt dem som tror på hans namn. De är inte födda av blod eller av köttets vilja eller av någon mans vilja utan av Gud. Och Ordet blev kött och bodde bland oss, och vi såg hans härlighet, en härlighet som den Enfödde har av Fadern, och han var full av nåd och sanning. Johannes vittnar om honom och ropar: "Det var om honom jag sade: Han som kommer efter mig är före mig, eftersom han var före mig." Av hans fullhet har vi alla fått, nåd och åter nåd. Ty lagen gavs genom Mose, men nåden och sanningen kom genom Jesus Kristus.'),
    PrayerSection(type: SectionType.response, text: 'Förhärligad är Gud i all tid. Amen.'),

    PrayerSection(type: SectionType.subtitle, text: 'Böndelar'),
    PrayerSection(type: SectionType.body,
        text: 'O Sanna Ljuset, du som upplyser varje människa som kommer till världen. Du kom till världen genom din kärlek till mänskligheten och hela skapelsen jublade över din tillkommelse. Du frälste vår fader Adam från förförelsen och befriade vår moder Eva från dödens födslovånda, och du gav oss barnaskapets Ande. Låt oss prisa och välsigna dig sägande:'),
    PrayerSection(type: SectionType.greek, text: 'Doxa Patri ke Eioa ke Agio Pnevmati'),
    PrayerSection(type: SectionType.body,
        text: 'När morgonens tid kommer till oss, o Kristus vår Gud, det sanna Ljuset, låt de upplysta sinnena och de ljusa tankarna lysa i oss. Låt inte lidandets mörker överskugga oss, så att vi prisar dig med förstånd, med David sägande: Mina ögon hastar före gryningen för att begrunda alla dina ord. Hör våra röster efter din stora barmhärtighet och rädda oss, o Herre, vår Gud, med din välvilja.'),
    PrayerSection(type: SectionType.greek, text: 'Nu och alltid och i evigheters evighet. Amen.'),
    PrayerSection(type: SectionType.body,
        text: 'Du är den ärade Ljusets Moder. Från solens uppgång till dess nedgång frambärs lovsånger till dig, o Gudaföderska, du den andra himmelen. Ty du är den strålande blomman som inte förändras och modern som förblev jungfru. Ty Fadern utvalde dig, den Helige Ande överskuggade dig, och Sonen steg ner och blev kött av dig. Be honom att ge frälsning åt världen som han skapade och att rädda den från frestelser. Låt oss prisa honom med en ny lovsång och välsigna honom nu och alltid och i evigheters evighet. Amen.'),

    PrayerSection(type: SectionType.subtitle, text: 'Änglarnas hymn'),
    PrayerSection(type: SectionType.body,
        text: 'Låt oss lovsjunga med änglarna sägande: Ära åt Gud i höjden och frid på jorden och bland människor hans välbehag. Vi prisar dig. Vi välsignar dig. Vi tjänar dig. Vi tillber dig. Vi bekänner dig. Vi uttalar din härlighet. Vi tackar dig för din stora härlighet, o Herre, konung över himlarna, Gud Fader, Pantokrator (den Allsmäktige), och Herren, den enfödde Sonen, Jesus Kristus, och den helige Ande.'),
    PrayerSection(type: SectionType.body,
        text: 'O Herre Gud, Guds Lamm, Faderns Son, du som bär världens synd, förbarma dig över oss. Du som bär världens synd, mottag våra böner. Du som sitter på Faderns högra sida, förbarma dig över oss. Du allena är helig. Du allena är den Högste, o Herre Jesus Kristus, och den helige Ande. Ära åt Gud Fadern. Amen. Jag välsignar dig varje dag och lovsjunger ditt heliga namn i evighet och i evigheters evighet. Amen. Från natten söker min själ dig tidigt, min Gud. Ty dina bud är ett ljus över jorden. Jag begrundar dina vägar, ty du har blivit min hjälpare. Tidigt om morgonen, Herre, hör du min röst; i morgonstunden står jag inför dig och du ser mig.'),

    ..._trisagion,
    ..._hellDig,
    ..._trosbekannelse,

    PrayerSection(type: SectionType.subtitle, text: 'Bön för avlösning'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, härskarornas Gud, du som är före evigheterna och består i evighet, du som skapade solen till att ge ljus åt dagen och natten till vila för alla människor. Vi tackar dig, Evige Konung, för du har låtit oss passera denna natt i frid och fört oss till dagens början. Därför ber vi dig, vår kung, du evigheternas konung: låt ditt ansiktes ljus lysa över oss och låt din gudomliga kunskaps ljus lysa över oss. Gör oss, o vår Mästare, till ljusets och dagens barn, så att vi kan gå igenom denna dag i rättfärdighet, renhet och god ordning, och fullborda återstoden av våra livsdagar utan anstöt. Genom nåden, välviljan och människokärleken som tillhör din enfödde Son, vår Herre Jesus Kristus, och genom din helige Andes gåva, nu och alltid och i evigheternas evighet. Amen.'),
    PrayerSection(type: SectionType.subtitle, text: 'Annan avlösning'),
    PrayerSection(type: SectionType.body,
        text: 'O Gud, du som låter ljuset bryta fram, som låter din sol gå upp över rättfärdiga och onda; du som skapade ljuset som lyser över världen, upplys våra sinnen, våra hjärtan och våra förstånd, o allas Mästare. Skänk oss i denna dag att vi må behaga dig i allt. Beskydda oss från allt ont, från varje synd och från varje motståndares kraft, genom Jesus Kristus, vår Herre. Han som är välsignad med dig och med den Helige Ande, Livgivaren, av samma väsen som du. Nu och alltid och i evigheternas evighet. Amen.'),

    ..._avslutning,
  ],
);

// ─── PRAYER 2: TREDJE TIMMEN ──────────────────────────────────────────────────

const Prayer tredjeTiman = Prayer(
  id: 'tredje',
  title: 'Tredje timmen',
  subtitle: 'Kl. 09:00',
  timeLabel: '09:00',
  sections: [
    PrayerSection(type: SectionType.prayerTitle, text: 'Tredje timmen'),
    ..._tacksagelse,
    ..._psalm50,

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 19'),
    PrayerSection(type: SectionType.body,
        text: 'Herren hör dig på nödens dag, Jakobs Guds namn beskyddar dig. Han sänder dig hjälp från helgedomen och stödjer dig från Sion. Han minns alla dina offer och tar emot dina brännoffer med välbehag. Herren ger dig enligt ditt hjärta och uppfyller alla dina råd. Vi skall jubla storligen åt din frälsning, i vår Guds namn skall vi triumfera. Herren uppfyller allt som du önskar. Nu vet jag att Herren har räddat sin smorde; han skall höra honom från sin heliga himmel genom sin högra hands frälsnings makt. Dessa med vagnar och dessa med hästar, och vi i Herren vår Guds namn triumferar. De snubblade och föll, men vi har rest oss och står upprätt. Herre, rädda din konung och hör oss på den dag när vi åkallar dig.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 22 – Herden'),
    PrayerSection(type: SectionType.body,
        text: 'Herren är min herde, ingenting skall fattas mig. Han låter mig vila på gröna ängar, Han har närt mig vid vilans vatten. Han återställer min själ, han leder mig på rättfärdighetens vägar för sitt namns skull. Ja, om jag än vandrar i dödsskuggans mitt, fruktar jag inget ont. Ty du är med mig, din käpp och din stav tröstar mig. Du dukar ett bord för mig inför dem som plågar mig, du har smort mitt huvud med olja, och din bägare flödar över för mig. Din barmhärtighet följer mig alla mina livsdagar, och jag ska bo i Herrens hus för alltid.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 23'),
    PrayerSection(type: SectionType.body,
        text: 'Jorden är Herrens och dess fullhet, världen och alla som bor däri. Han har grundat den på haven, och på floderna har han befäst den. Vem får gå upp på Herrens berg, och vem får stå på hans heliga plats? Den som har oskyldiga händer och ett rent hjärta, den som inte har vänt sin själ till tomhet och inte har svurit till sin nästas skada. Han skall få välsignelse av Herren och barmhärtighet av sin frälsnings Gud. Detta är det släkte som söker Herren, de som söker Jakobs Guds ansikte. Höj portarna, ni furstar, lyft er, eviga portar, så skall härlighetens konung träda in. Vem är denne härlighetens konung? Det är Herren, stark och väldig, Herren, mäktig i strid. Höj portarna, ni furstar, lyft er, eviga portar, så skall härlighetens konung träda in. Vem är denne härlighetens konung? Det är Härskarornas Herre, han är ärans konung.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 25'),
    PrayerSection(type: SectionType.body,
        text: 'Döm mig, Herre, ty jag har vandrat i min oskuld. Jag har förtröstat på Herren, jag skall inte försvagas. Pröva mig, Herre, och granska mig, rena mina njurar och mitt hjärta. Ty din barmhärtighet är inför mina ögon, jag har funnit behag i din sanning. Jag har inte satt mig i tomhetens råd, och med laglösa skall jag aldrig beblanda mig med. Jag har hatat de ondas församling, och bland ogudaktiga skall jag aldrig sitta. Jag vill tvätta mina händer i oskuld och gå omkring ditt altare, Herre, för att höra lovsångens ljud och uttala alla dina under. Herre, jag älskar ditt hus skönhet och platsen där din härlighet bor. Låt inte min själ gå under med de ogudaktiga eller mitt liv bland blodsmän. I deras händer finns laglöshet, och deras högra hand är fylld av mutor. Men jag har vandrat i min oskuld, friköp mig och förbarma dig över mig. Ty min fot står på rätt väg, i församlingarna skall jag välsigna dig, Herre.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 28'),
    PrayerSection(type: SectionType.body,
        text: 'Frambär till Herren, ni Guds söner, frambär till Herren unga baggar, frambär till Herren ära och pris. Frambär till Herren ära åt hans namn, knäfall inför Herren i hans heliga förgård. Herrens röst är över vattnen, härlighetens Gud dundrade, Herren över stora vatten. Herrens röst är stark, Herrens röst är i majestät. Herrens röst bryter cedrar, ja, Herren skall bryta Libanons cedrar. Han skall krossa dem som kalven Libanon, och Hans älskade är som en ung enhörning. Herrens är rösten som delar eldsflamman, Herrens är rösten som skakar öknen, ja, Herren skall skaka Kades öken. Herrens är rösten som gör hjortarna beredda och som skall avtäcka skogar, och i hans tempel förkunnar alla Hans ära. Herren tronar över floden, och Herren sitter som konung för evigt. Herren skall ge styrka åt sitt folk, Herren skall välsigna sitt folk med frid.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 29'),
    PrayerSection(type: SectionType.body,
        text: 'Jag skall upphöja dig, Herre, ty du har dragit mig upp, du har inte låtit mina fiender glädja sig över mig. Herre, min Gud, jag har ropat till dig, och du har helat mig. Herre, du förde min själ upp ur dödsriket, du räddade mig från dem som stiger ned i avgrunden. Lovsjung Herren, ni hans heliga, bekänn hans helighet och prisa den. Ty i hans vrede finns harm och liv i hans vilja, på aftonen skall gråten gästa, men om morgonen glädje. Jag sade i min välgång: "Jag skall aldrig mera vackla." O Herre, i ditt behag lade du kraft till min skönhet, du vände ditt ansikte från mig, och jag blev förskräckt. Till dig, Herre, ropar jag och åkallar min Gud: "Vad nyttar mitt blod till när jag stiger ned i förgängelse? Inte skall väl stoftet prisa dig eller förkunna din sanning?" Herren har hört mig och har förbarmat sig över mig, Herren har blivit min hjälpare. För mig har du vänt min klagan till lycka, du har rivit sönder min sorgdräkt och omgjordat mig med jubel, så att min ära kan lovsjunga dig och inte drabbas av sorg, Herre, min Gud, i evighet skall jag bekänna dig.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 33'),
    PrayerSection(type: SectionType.body,
        text: 'Jag vill välsigna Herren alltid, ständigt skall hans lov vara i min mun. Min själ skall berömma sig av Herren, de ödmjuka må höra det och glädja sig. Lova med mig Herrens storhet, låt oss tillsammans upphöja hans namn. Jag sökte Herren, och han hörde mig, och ur alla mina bedrövelser befriade han mig. Träd fram till honom och bli upplysta, och era ansikten ska inte komma att skämmas. Här är en fattig som ropade, och Herren hörde honom och räddade honom ur alla hans lidanden. Herrens ängel skall lägra sig kring dem som fruktar honom, och han skall rädda dem. Smaka och se att Herren är god, salig den som förtröstar på Honom. Frukta Herren, alla ni hans heliga, ty inget fattas dem som fruktar honom. Rika har blivit fattiga och fått hungra, men de som söker Herren har inte brist på något gott.'),
    PrayerSection(type: SectionType.body,
        text: 'Kom, barn, hör mig, jag skall lära er Herrens fruktan. Var finns en människa som vill få leva, som älskar att se goda dagar? Håll då din tunga från det onda och dina läppar från att tala svek. Vik bort från det onda och gör det goda, sök frid och sträva efter den. Herrens ögon är vända mot de rättfärdiga och hans öron till deras bön. Herrens ansikte är vänt mot dem som gör ont för att utplåna deras minne från jorden. De rättfärdiga ropade, och Herren lyssnade till dem, och ur all deras nöd räddade han dem. Herren är nära dem som har ett förkrossat hjärta, han skall rädda dem som är ödmjuka i anden. Många är de rättfärdigas lidanden, och ur alla dessa skall Herren befria dem. Herren skall bevara deras ben, inte ett enda av dem skall brytas. Syndarnas död är ond, och de som hatar den rättfärdige skall begå fel. Men sina tjänares själar förlossar Herren, och ingen skall begå fel som förtröstar på Honom.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 40'),
    PrayerSection(type: SectionType.body,
        text: 'Salig den som bryr sig om den fattige och arme, på olyckans dag skall Herren rädda honom. Må Herren bevara honom och ge honom liv och göra honom salig i landet och inte överlämna honom i hans fienders händer. Må Herren hjälpa honom på hans plågas bädd, du har vänt hela hans sjuksäng i hans sjukdom. Jag sade: "Herre, förbarma dig över mig, hela min själ, ty jag har syndat mot dig. Mina fiender har talat ont mot mig: När skall han dö och hans namn förgås?" Och om han gick in för att se, talade han tomma ord; hans hjärta samlade ondska åt sig själv. Han gick ut utanför och talade på samma sätt. Mot mig viskade alla mina fiender, mot mig planerade de ont. Ett laglöst ord lade de ned mot mig: "Inte skall väl den som sover kunna stå upp igen?" Ty min fridsman som jag hoppades på, den som åt mitt bröd, lyfte sin häl mot mig. Men du, Herre, förbarma dig över mig och res mig upp, och jag ska vedergälla dem. Så vet jag att du har behag till mig, ty fienden skall aldrig få glädja sig över mig. Men du har stöttat mig i min oskuld, och har befäst mig inför dig för evigt. Välsignad är Herren Israels Gud, från evighet till evighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 42'),
    PrayerSection(type: SectionType.body,
        text: 'Döm mig, Gud, och avgör min sak, rädda mig från ett gudlöst folk, från den orättfärdiga och svekfulla människan. Ty du, o Gud, är min styrka, varför har du förkastat mig, och varför måste jag gå sorgsen och plågad av min fiende? Sänd ut ditt ljus och din sanning, de ska leda mig, och de ska föra mig till ditt heliga berg och till dina boningar. Och jag skall gå in till Guds altare, till Gud som gläder min ungdom, jag skall prisa dig på harpa, Gud, min Gud. Varför är du bedrövad, min själ, och varför oroar du mig? Hoppas på Gud, ty jag skall bekänna Honom, mitt ansiktes frälsning är min Gud.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 44'),
    PrayerSection(type: SectionType.body,
        text: 'Mitt hjärta har flödat över av goda ord, jag talar mitt verk för konungen. Min tunga är en skicklig skrivares penna. Du är skönare än människors söner; nåd har utgjutits på dina läppar, därför har Gud välsignat dig för evighet. Spänn ditt svärd vid din höft, o du mäktige, i din prakt och skönhet. Spänn bågen, ha framgång och regera för sanning, mildhet och rättfärdighet, och din högra hand ska underbart vägleda dig. Dina pilar är skarpa, du mäktige, folken skall falla under dig, i hjärtat på kungens fiender. Gud, din tron står i evigheters evighet, rättens spira är ditt rikes spira. Du har älskat rättfärdighet och hatat överträdelse, därför har Gud, din Gud, smort dig med glädjens olja mer än dina likar.'),
    PrayerSection(type: SectionType.body,
        text: 'Hör, dotter, och se, och böj ditt öra, glöm ditt folk och din faders hus. Ty konungen har fått åtrå till din skönhet, ty han är din herre. All härlighet hos kungens dotter är inifrån i skimrande skrud med gyllene fransar. Jungfrur skall föras in till konungen i hennes följe, de som är närmast henne skall föras in till dig. De skall föras in under glädje och fröjd, de skall föras in i konungens tempel. I dina fäders ställe föddes söner åt dig, du skall sätta dem som härskare över hela jorden. De skall komma ihåg ditt namn från släkte till släkte, därför skall folken prisa dig i evighet och i evigheters evighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 45'),
    PrayerSection(type: SectionType.body,
        text: 'Gud är vår tillflykt och styrka, en hjälpare i bedrövelser som drabbat oss hårt. Därför skall vi inte frukta när jorden bävar, och bergen störtar ned i havens djup. Deras vatten dånade och rördes upp, bergen skakades av hans kraft. Flodens strömmar gläder Guds stad, den Högste har helgat sin boning. Gud är i dess mitt, den skall inte skakas, Gud skall hjälpa den när dagen gryr. Folken darrade, riken vacklade, han lät höra sin röst, jorden skakades. Härskarornas Herre är med oss, Jakobs Gud är vår hjälpare. Kom och se Guds gärningar, vilka under han har satt på jorden. Han gör slut på krig ända till jordens ändar, han ska krossa båge och bryta sönder vapen, sköldarna skall han bränna upp i eld. Var stilla och vet att jag är Gud, jag skall upphöjas bland folken, upphöjas på jorden. Härskarornas Herre är med oss, vår hjälpare är Jakobs Gud.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 46'),
    PrayerSection(type: SectionType.body,
        text: 'Klappa i händerna, alla folk, höj jubel till Gud med glädjens röst. Ty Herren, den Högste, är fruktansvärd, en stor konung över hela jorden. Han lade folk under oss, hednafolk under våra fötter. Han har utvalt sin arvedel åt oss, Jakobs skönhet som han älskar. Gud steg upp under jubel, Herren vid basunens ljud. Sjung lovsång till vår Gud, sjung lovsång; sjung lovsång till vår kung, sjung lovsång. Ty Gud är konung över hela jorden, sjung lovsång med förstånd. Gud har blivit konung över folken, Herren sitter på sin heliga tron. Folkens furstar har samlats med Abrahams Gud, ty jordens mäktiga tillhör Gud, högt har de blivit upplyfta.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Evangelium enl. Johannes (14:26–15:3)'),
    PrayerSection(type: SectionType.body,
        text: 'Men Hjälparen, den helige Ande, som Fadern skall sända i mitt namn, han ska lära er allt och påminna er om allt vad jag har sagt er. Frid lämnar jag åt er, min frid ger jag er; jag ger er inte så som världen ger. Låt inte era hjärtan oroas och tappa inte modet. Ni har hört att jag sade er: Jag går bort och kommer tillbaka till er. Om ni älskade mig skulle ni glädjas över att jag går till Fadern, för Fadern är större än jag. Och nu har jag sagt er detta innan det sker, för att ni ska tro när det sker. Jag skall inte tala mycket med er mer, för denna världens furste kommer, men han har inget i mig. Men för att världen skall veta att jag älskar Fadern och gör så som Fadern har befallt mig: Stå upp, låt oss gå härifrån.'),
    PrayerSection(type: SectionType.body,
        text: 'Jag är det sanna vinträdet, och min Fader är vinodlaren. Varje gren i mig som inte bär frukt tar han bort; och varje gren som bär frukt rensar han, så att den bär mer frukt. Ni är redan rena på grund av det ord som jag har talat till er. Förbli i mig, så förblir jag i er.'),
    PrayerSection(type: SectionType.response, text: 'Förhärligad är Gud i alltid. Amen.'),

    PrayerSection(type: SectionType.subtitle, text: 'Böndelar'),
    PrayerSection(type: SectionType.body,
        text: 'Din Helige Ande, Herre, som du sände över dina heliga lärjungar och dina ärade apostlar i den tredje timmen; tag Honom inte ifrån oss, o Gode, men förnya honom i oss.'),
    PrayerSection(type: SectionType.body,
        text: 'Skapa i mig, Gud, ett rent hjärta, förnya en rätt ande i mitt innersta. Förkasta mig inte från ditt ansikte och ta inte din helige Ande ifrån mig.'),
    PrayerSection(type: SectionType.greek, text: 'Zoksapatri ke Eyo ke Agio Bnevmati'),
    PrayerSection(type: SectionType.body,
        text: 'O Herre, du som sände din helige Ande över dina heliga lärjungar och dina ärade apostlar i den tredje timmen; tag Honom inte ifrån oss, o den Gode. Men vi ber dig, vår Herre Jesus Kristus, Ordet, Guds Son, att du förnyar Honom i oss: en rätt och livgivande ande, en profetians och kyskhetens ande, en helighetens, rättvisans och kraftens ande, o du som förmår allt. Ty du är våra själars ljus, du som upplyser varje människa som kommer till världen; förbarma dig över oss.'),
    PrayerSection(type: SectionType.greek, text: 'Ke nin ke ai, ke eis tous eonas ton eonon. Amen.'),
    PrayerSection(type: SectionType.body,
        text: 'O Gudaföderska, du är det sanna vinträdet som bär livets klase. Vi ber dig, du full av nåd, med apostlarna, att be för våra själars frälsning. Välsignad är Herren, vår Gud. Välsignad är Herren dag för dag; han bereder vår väg, ty han är vår frälsnings Gud.'),
    PrayerSection(type: SectionType.greek, text: 'Ke nin ke ai, ke eis tous eonas ton eonon. Amen.'),
    PrayerSection(type: SectionType.body,
        text: 'O Tröstaren, himmelske Konung, sanningens Ande, du som är överallt och uppfyller allting, det godas skatt och livets givare; kom och värdiga dig att bo i oss, rena oss från all befläckelse, o Gode, och fräls våra själar.'),
    PrayerSection(type: SectionType.greek, text: 'Zoksapatri ke Eyo ke Agio Bnevmati'),
    PrayerSection(type: SectionType.body,
        text: 'Såsom du var med dina lärjungar, o Frälsare, och gav dem frid, så kom även och var med oss, och skänk oss din frid; och fräls oss och rädda våra själar.'),
    PrayerSection(type: SectionType.greek, text: 'Ke nin ke ai, ke eis tous eonas ton eonon. Amen.'),
    PrayerSection(type: SectionType.response,
        text: 'När vi står inför din helgedom, räknas det som om vi står i himlen. O Gudaföderska, du är himmelens port; öppna för oss barmhärtighetens dörr.'),

    PrayerSection(type: SectionType.subtitle, text: 'Bön för avlösning'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, all välviljans Gud och all trösts Herre, du som i varje stund tröstar oss genom din helige Andes tröst, vi tackar dig för att du rest oss upp till bön i denna heliga timme, i vilken din helige Andes nåd rikligen utgöts över dina heliga lärjungar och dina ärade och saliga apostlar som eldstungor. Vi ber och bönfaller dig, o Människoälskande: Ta emot våra böner, förlåt våra synder och sänd över oss din helige Andes nåd, och rena oss från all orenhet i kropp och själ, led oss in i ett andligt levnadssätt, så att vi vandrar i Anden och inte fullbordar köttets begär. Gör oss värdiga att tjäna dig i renhet och rättfärdighet alla våra livsdagar. Ty dig tillkommer äran, värdighet och makten, tillsammans med din gode Fader och den helige Ande, nu och alltid och i evigheternas evighet. Amen.'),

    ..._avslutning,
  ],
);

// ─── PRAYER 3: ELFTE TIMMEN ───────────────────────────────────────────────────

const Prayer elfteTiman = Prayer(
  id: 'elfte',
  title: 'Elfte timmen',
  subtitle: 'Kl. 17:00',
  timeLabel: '17:00',
  sections: [
    PrayerSection(type: SectionType.prayerTitle, text: 'Elfte timmen'),
    ..._tacksagelse,
    ..._psalm50,

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 116'),
    PrayerSection(type: SectionType.body,
        text: 'Prisa Herren, alla folk; prisa Honom, alla folk. Ty Hans barmhärtighet är väldig över oss, och Herrens sanning består i evighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 117'),
    PrayerSection(type: SectionType.body,
        text: 'Tacka Herren, ty Han är god, ty Hans barmhärtighet varar i evighet. Må Israels hus säga att Han är god, ty Hans barmhärtighet varar i evighet. Må Arons hus säga att Han är god, ty Hans barmhärtighet varar i evighet. Låt alla som fruktar Herren säga att Han är god, ty Hans barmhärtighet varar i evighet. I mitt trångmål ropade jag till Herren, och Han hörde mig och förde mig ut till vid rymd. Herren är min hjälpare, jag skall inte frukta vad en människa än må göra mot mig. Herren är för mig en hjälpare, och jag skall se på mina fiender. Gott att förtrösta på Herren än att förtrösta på människan. Gott är att hoppas på Herren, än att hoppas på furstarna.'),
    PrayerSection(type: SectionType.body,
        text: 'Alla folk omringade mig, och i Herrens namn försvarade jag mig mot dem. De omringade mig, ja de omringade mig, och i Herrens namn slog jag tillbaka dem. De omringade mig såsom bin runt en vaxkaka; de flammade upp såsom eld i törnen, och i Herrens namn försvarade jag mig mot dem. Stött blev jag, jag störtades för att falla, men Herren stödde mig. Herren är min starkhet och min lovsång, och Han blev mig till frälsning. Röst av jubel och av frälsning i de rättfärdigas tält. Herrens högra hand utförde sin kraft. Herrens högra hand har upphöjt mig, Herrens högra hand utförde sin kraft. Jag skall inte dö, utan leva och berätta om Herrens gärningar. Tuktande tuktade Herren mig, men åt döden överlämnade han mig inte.'),
    PrayerSection(type: SectionType.body,
        text: 'Öppna för mig rättfärdighetens portar; så att jag kan träda in i dem och bekänna Herren. Detta är Herrens port, de rättfärdiga ska gå in genom den. Jag vill tacka Dig, ty Du har hört mig och Du blev mig till frälsning. Stenen som byggarna förkastade, den blev till hörnsten. Genom Herren blev detta, och underbart är det i våra ögon. Detta är den dag som Herren har gjort; låt oss jubla och glädjas i den.'),
    PrayerSection(type: SectionType.response, text: 'O Herre, fräls nu! O Herre, låt vägen gå väl! Välsignad är han som kommer i Herrens namn.'),
    PrayerSection(type: SectionType.body,
        text: 'Vi har välsignat er från Herrens hus. Gud är Herren och han har lyst över oss; ordna festen med täta grenar ända till altarets horn. Du är min Gud, och jag vill tacka Dig; min Gud är du, och jag skall upphöja dig, jag skall tacka dig, ty du hörde mig och blev för mig till frälsning. Tacka Herren, ty Han är god, ty Hans barmhärtighet varar i evighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 119'),
    PrayerSection(type: SectionType.body,
        text: 'Till Herren ropade jag i mitt trångmål, och Han hörde mig. O Herre, rädda min själ från orättfärdiga läppar och från en svekfull tunga. Vad skall ges åt dig, och vad skulle läggas till dig, du svekfulla tunga? Den mäktiges vässade pilar, tillsammans med ödemarkens glödande kol. Ve mig! Ty mitt främlingskap har blivit långt; jag har bott bland Kedars tält. Länge har min själ bott i främlingskap. Med dem som hatar friden var jag fridsam; när jag talade till dem, stred de mot mig utan orsak.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 120'),
    PrayerSection(type: SectionType.body,
        text: 'Jag har lyft mina ögon upp till bergen: varifrån skall min hjälp komma? Min hjälp kommer från Herren, som har gjort himmel och jord. Han skall inte låta din fot vackla, inte heller slumrar Han som bevarar dig. Se, Han som bevarar Israel, Han skall varken slumra eller sova. Herren skall bevara dig. Herren är skydd för dig vid din högra hand. Solen skall inte bränna dig om dagen eller månen om natten. Herren skall bevara dig från allt ont. Han skall bevara din själ. Herren skall bevara din ingång och din utgång från nu och i evighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 121'),
    PrayerSection(type: SectionType.body,
        text: 'Jag gladde mig när de sade till mig: "Vi ska gå till Herrens hus." Våra fötter stod i dina gårdar, Jerusalem. Jerusalem, som är uppbyggd såsom en stad, som är förenad till ett. Ty dit steg stammarna upp, Herrens stammar, ett vittnesbörd för Israel, för att bekänna Herrens namn. Ty där satt troner till dom, troner över Davids hus. Be nu om Jerusalems frid, och välgång för dem som älskar dig. Frid vare nu i din styrka och välgång i dina torn. För mina bröders och mina närståendes skull talade jag nu frid över dig. För Herrens, vår Guds, hus skull har jag sökt det goda för dig.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 122'),
    PrayerSection(type: SectionType.body,
        text: 'Jag lyfte mina ögon upp till Dig, Du som bor i himmelen. Se, såsom tjänares ögon riktade mot deras herrars händer, såsom en tjänstekvinnas ögon mot hennes härskarinnas hand, så skådar våra ögon mot Herren, vår Gud, till dess Han förbarmar sig över oss. Förbarma Dig över oss, o Herre, förbarma Dig över oss, ty vi har blivit övermåttan mättade med förakt. Alltför mycket har vår själ blivit mättad av hån från de välmående och förakt från de högmodiga.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 123'),
    PrayerSection(type: SectionType.body,
        text: 'Om inte Herren hade varit med oss — så må Israel säga — om inte Herren hade varit med oss, när människor reste sig mot oss. Då skulle de ha slukat oss levande när deras vrede upptändes mot oss, då skulle vattnet ha dränkt oss. Vår själ skulle ha fått gå igenom en ström, då hade vår själ gått under i det obändiga vattnet. Välsignad är Herren, som inte gav oss till byte åt deras tänder. Vår själ blev räddad som en sparv ur jägarens snara; snaran brast, och vi blev räddade. Vår hjälp är i Herrens namn, Han som gjorde himlen och jorden.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 124'),
    PrayerSection(type: SectionType.body,
        text: 'De som förtröstar på Herren är som Sions berg. Den som bor i Jerusalem skall inte vackla till evighet. Bergen är runt omkring henne, och Herren är runt omkring sitt folk, från nu och till evighet. Ty Han skall inte låta syndarnas stav råda över de rättfärdigas arvedel, så att de rättfärdiga inte ska sträcka ut sina händer i laglöshet. Gör gott, o Herre, mot de goda och mot dem som är raka i hjärtat. Men dem som viker av till krokiga vägar skall Herren föra bort tillsammans med dem som gör laglöshet. Frid över Israel.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 125'),
    PrayerSection(type: SectionType.body,
        text: 'När Herren vände Sions fångenskap, blev vi såsom tröstade. Då fylldes vår mun med glädje, och vår tunga med jubel. Då skall de säga bland hednafolken: "Herren har gjort stora ting med dem." Herren har gjort stora ting med oss, och vi blev glada. Vänd tillbaka, Herre, vår fångenskap, som strömfloder i södern. De som so med tårar ska skörda med jubel. Gående gick de och grät, bärande sina utsäden; men de kommer åter med jubel, bärande sina kärvar.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 126'),
    PrayerSection(type: SectionType.body,
        text: 'Om Herren inte bygger huset, förgäves mödade sig de som bygger det. Om Herren inte vakar över staden, då har väktaren vakat förgäves. Förgäves är det för er att stiga upp tidigt, att resa er efter att ha suttit, ni som äter smärtans bröd; när han ger sömn åt sina älskade. Se, söner är Herrens arvedel, livmoderns frukt är en lön. Som pilar i den mäktiges hand, så är de utsändas söner. Salig är den som fyller sin längtan med dem; de skall inte komma på skam, när de talar med sina fiender i portarna.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 127'),
    PrayerSection(type: SectionType.body,
        text: 'Saliga är alla som fruktar Herren, de som vandrar på Hans vägar. Du skall äta frukten av dina mödor; salig är du, och det skall gå dig väl. Din hustru skall vara som ett fruktsamt vinträd vid sidorna av ditt hus, dina söner som nyplanterade olivskott runt ditt bord. Se, så blir den man välsignad som fruktar Herren. Herren välsigne dig från Sion, och må du få se Jerusalems goda i alla dina livsdagar, och må du se dina söners söner. Frid över Israel.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 128'),
    PrayerSection(type: SectionType.body,
        text: 'Många gånger har de stridit mot mig från min ungdom — må Israel nu säga — många gånger har de stridit mot mig från min ungdom, men de hade inte styrka över mig. På min rygg plöjde syndarna; de förlängde sina fårors laglöshet. Herren är rättfärdig: Han högg av syndarnas nackar. De ska komma på skam och vika tillbaka, alla de som hatade Sion. Må de bli som gräs på taken, som vissnar innan det rycks upp, av vilket skördemannen inte fyllde sin hand, och inte heller sin famn, den som samlar kärvarna. Och de som går förbi sade inte: "Herrens välsignelse över er; vi har välsignat er i Herrens namn."'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Lukasevangeliet 4:38–41'),
    PrayerSection(type: SectionType.body,
        text: 'Jesus lämnade synagogan och gick hem till Simon. Där låg Simons svärmor i hög feber, och de bad Jesus hjälpa henne. Han gick då fram och lutade sig över henne och talade strängt till febern, och den släppte. Genast steg hon upp och betjänade dem. När solen gick ner kom alla till honom med sina sjuka som led av olika åkommor, och han lade händerna på var och en av dem och botade dem. Även onda andar for ut ur många, och de skrek: "Du är Guds Son!" Men han tillrättavisade dem och lät dem inte tala, eftersom de visste att han var Messias.'),

    PrayerSection(type: SectionType.subtitle, text: 'Böndelar – Ångerns bön'),
    PrayerSection(type: SectionType.body,
        text: 'Om den rättfärdige med knappt blir räddad, på vilket sätt ska jag visa mig, jag som är syndaren? Dagens börda och hetta har jag inte uthärdat på grund av min mänskliga svaghet. Men Du, o barmhärtige Gud, räkna mig bland dem från den elfte timmen. Ty se, i synd är jag född, och i synd har min moder burit mig. Därför vågar jag inte se upp mot himlen, utan jag förtröstar på din rika barmhärtighet och din kärlek till mänskligheten, ropande och sägande: O Gud, förlåt mig, jag syndare, och förbarma Dig över mig.'),
    PrayerSection(type: SectionType.response, text: 'Ära vare Fadern och Sonen och den Helige Ande.'),
    PrayerSection(type: SectionType.body,
        text: 'Skynda, o Frälsare, och öppna för mig Dina faderliga famnar, ty jag har slösat bort mitt liv i njutningar och begär, och dagen har flugit förbi och passerat. Se, nu förtröstar jag på rikedomen av Din oändliga medkänsla. Överge inte ett förkrossat hjärta som är i behov av Din barmhärtighet. Ty till Dig ropar jag, o Herre, med fruktan: Far, jag har syndat mot himlen och inför Dig. Jag är inte längre värd att kallas Din son. Låt mig få bli som en av Dina daglönare.'),
    PrayerSection(type: SectionType.greek, text: 'Nu och alltid och i evigheternas evigheter. Amen.'),
    PrayerSection(type: SectionType.body,
        text: 'Ty jag har syndat med flit och med hjärtats fröjd, har hängivit mig åt varje synd med begär och iver, och har gjort mig förtjänt av varje lidande och varje dom. Så bered åt mig omvändelsens vägar, o du Jungfru, vår Herrinna. Ty dig åkallar jag, och genom dig ber jag om förbön, och till dig ropar jag att du må hjälpa mig så att jag inte kommer på skam. När min ande skiljs från min kropp, var med mig, och besegra fiendens planer, och stäng dödsrikets portar, så att de inte må sluka min själ, o du obefläckade brud åt den sanne Brudgummen.'),

    PrayerSection(type: SectionType.subtitle, text: 'Bön om avlösning'),
    PrayerSection(type: SectionType.body,
        text: 'Vi tackar Dig, o vår medlidande Konung, ty Du har låtit oss passera denna dag i frid, och Du har fört oss till kvällen med tacksägelse, och Du har gjort oss värdiga att se ljuset fram till kvällen. Tag emot vår lovprisning vi nu frambär, och rädda oss från motståndarens listiga grepp, och upphäv alla hans snaror som är utlagda mot oss. Skänk oss under denna kommande natt frid utan smärta, utan oro, utan möda och utan illusioner, så att vi också må genomgå den i frid och renhet, och stå upp till lovsånger och böner. Vid varje tid och på varje plats prisar vi Ditt heliga namn i allt, tillsammans med Fadern som är ofattbar och utan början, och den Helige Ande, Livgivaren, som är av samma väsen som Du, nu och alltid och i evigheternas evighet. Amen.'),

    ..._avslutning,
  ],
);

// ─── PRAYER 4: NATTBÖNEN ─────────────────────────────────────────────────────

const Prayer nattbonen = Prayer(
  id: 'natt',
  title: 'Nattbönen',
  subtitle: 'Kompletorium',
  timeLabel: '21:00',
  sections: [
    PrayerSection(type: SectionType.prayerTitle, text: 'Nattbönen\nKompletorium'),
    ..._tacksagelse,
    ..._psalm50,

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 119 – Ur djupet'),
    PrayerSection(type: SectionType.body,
        text: 'Ur djupet ropar jag till Dig, Herre. Herre, hör min röst; låt Dina öron vara uppmärksamma på min åkallans röst. Om Du skulle räkna överträdelser, Herre, vem kan då bestå? Ty hos dig finns förlåtelsen, för ditt namns skull har jag väntat på Dig, Herre; min själ väntade på ditt ord. Min själ hoppas på Herren. Från morgonväkten till nattväkten; från morgonväkten må Israel hoppas på Herren. Ty hos Herren finns barmhärtighet, och hos honom finns riklig återlösning, och Han skall friköpa Israel från alla dess överträdelser.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 130'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, mitt hjärta har inte blivit upphöjt, inte heller har mina ögon blivit höjda, inte heller har jag vandrat i stora ting eller bland underbara ting som övergår mig. Om jag inte hade haft ödmjukt sinne, utan upphöjt min själ som ett avvant barn hos sin mor, så skulle du vedergälla det på min själ. Må Israel hoppas på Herren, från nu och till evighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 131'),
    PrayerSection(type: SectionType.body,
        text: 'Kom ihåg, Herre, David och all hans mildhet, hur han svor Herren en ed, gav ett löfte åt Jakobs Gud: "Jag skall inte gå in i mitt hus, inte stiga upp på min bädd, jag skall inte ge mina ögon sömn eller mina ögonlock vila och inte låta mina tinningar få vila, förrän jag finner en plats för Herren, en boning för Jakobs Gud. Se, vi hörde om den i Ephratha, vi fann den på skogens fält. Låt oss gå in i hans boningar, låt oss tillbe vid platsen där hans fötter har stått. Stå upp, Herre, till din viloplats, du och din helighets ark. Dina präster skall klä sig i rättfärdighet, och dina fromma skall jubla. För Davids, din tjänares, skull, vänd inte bort ansiktet från din smorde."'),
    PrayerSection(type: SectionType.body,
        text: 'Herren svor David en sann ed, och han skall inte upphäva den: "Av din livsfrukt skall jag sätta på din tron. Om dina söner håller mitt förbund och de vittnesbörd som jag lär dem, då skall också deras söner för evigt sitta på din tron." Ty Herren har utvalt Sion, han har utsett henne till sin boning. Detta är min viloplats för evigheters evighet, här skall jag bo, ty jag har utvalt den. Hennes förråd skall jag välsigna rikligen, hennes fattiga skall jag mätta med bröd. Hennes präster skall jag kläda i frälsning, och hennes fromma skall jubla i jubel. Där skall jag låta ett horn spira fram åt David, jag har berett en lampa för min smorde. Hans fiender skall jag kläda i skam, över honom skall min helighet blomstra.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 132'),
    PrayerSection(type: SectionType.body,
        text: 'Se hur gott, hur ljuvligt det är när bröder bor tillsammans i enighet. Det är som välluktande olja på huvudet, som rinner ner i skägget, i Arons skägg, som rinner ner på kanten av hans kläder. Det är som Hermons dagg som faller ner på Sions berg. Ty där befallde Herren välsignelsen och liv för evigt.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 133'),
    PrayerSection(type: SectionType.body,
        text: 'Se nu, välsigna Herren, alla ni Herrens tjänare, ni som står i Herrens hus, i gårdarna till vår Guds hus. Under nätterna, lyft era händer mot det heliga och välsigna Herren. Herren skall välsigna dig från Sion, han som skapade himlen och jorden.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 136'),
    PrayerSection(type: SectionType.body,
        text: 'Vid Babels floder, där satt vi och grät när vi mindes Sion. I pilträdens mitt hängde vi upp våra instrument. Ty där frågade de oss, de som hade fört oss i fångenskap, om ord av sånger, och de som hade fört bort oss bad om en lovsång: "Sjung för oss av Sions sånger." Hur skall vi kunna sjunga en Herrens sång i ett främmande land? Om jag har glömt dig, Jerusalem, må min högra hand glömmas. Min tunga må fastna vid min strupe om jag inte minns dig, om jag inte sätter Jerusalem som det främsta i min glädje. Minns, Herre, Edoms söner, som sade på Jerusalems dag: "Riv ner, riv ner ända ner till dess grundvalar." Dotter Babylon, du olyckliga, salig är den som ska vedergälla dig din vedergällning.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 137'),
    PrayerSection(type: SectionType.body,
        text: 'Jag skall bekänna dig, Herre, av hela mitt hjärta, och inför änglar skall jag lovsjunga dig, ty du har hört alla ord från min mun. Jag vill falla ned inför ditt heliga tempel och prisa ditt namn för din barmhärtighet och din sanning, ty du har gjort ditt heliga namn stort över allting. Den dag jag åkallar dig, hör mig snabbt, du skall stärka mig i min själ med din kraft. Må alla jordens konungar bekänna dig, Herre, ty de har hört alla orden från din mun. Må de sjunga på Herrens vägar, ty Herrens härlighet är stor. Ty Herren är upphöjd och vakar över de ringa, och de högmodiga känner han på avstånd. Om jag vandrar mitt i nöd, skall du ge mig liv, mot mina fienders vrede har du sträckt ut din hand, och din högra hand har räddat mig. Herren skall vedergälla för mig, Herre, din barmhärtighet varar i evighet, överge inte dina händers verk.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 140'),
    PrayerSection(type: SectionType.body,
        text: 'Herre, jag har ropat till dig, lyssna till min åkallan. Må min bön riktas som rökelse inför dig, mina händers upplyftande som ett aftonoffer. Sätt, Herre, en vakt för min mun och en skyddande dörr kring mina läppar. Böj inte mitt hjärta mot onda ord för att urskulda sig med ursäkter i synder med människor som handlar laglöst, må jag inte förena mig med deras utvalda. Den rättfärdige skall tukta mig i barmhärtighet och tillrättavisa mig, men syndarens olja må inte smörja mitt huvud, ty ännu är också min bön vänd mot deras välbehag. Deras domare blev uppslukade vid klippan; de skall höra mina ord, ty de blev ljuvliga. Som jordklumpar spricker sönder över marken, så skingrades deras ben i dödsriket. Ty mot dig, Herre, Herre, är mina ögon, till dig har jag satt mitt hopp. Beröva inte min själ. Bevara mig för en snara som de har lagt ut för mig, och från fallgroparna hos dem som gör överträdelse. Syndarna skall falla i sitt eget nät. Jag förblir ensam, tills jag går förbi.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 141'),
    PrayerSection(type: SectionType.body,
        text: 'Med min röst ropade jag till Herren, med min röst bad jag till Herren. Jag skall utgjuta min bön inför honom, min nöd förkunnar jag inför honom. När min ande tynade bort inom mig, då kände du mina stigar. På den väg som jag vandrade har de gömt en snara för mig. Jag skådade på min högra sida och såg efter, men det fanns ingen som kände mig. Flykten gick förlorad för mig, och det finns ingen som söker min själ. Jag ropade till Herren, jag sade: "Du är mitt hopp, min del i de levandes land." Ge akt på min bön, ty jag är djupt förödmjukad. Rädda mig från dem som förföljer mig, ty de har blivit starkare än jag. För ut min själ ur fängelset, så att jag kan tacka ditt namn, Herre. De rättfärdiga väntar på mig tills du vedergäller mig.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 145'),
    PrayerSection(type: SectionType.body,
        text: 'Lova Herren, min själ. Jag vill lova Herren så länge jag lever, jag vill lovsjunga min Gud så länge jag finns till. Förlita er inte på furstar eller på människobarn, hos vilka det inte finns frälsning. Hans ande går ut, och han återvänder till sin jord; på den dagen förgår alla hans tankar. Salig är den som har Jakobs Gud till sin hjälpare, hans hopp är hos Herren, hans Gud, han som har gjort himlen och jorden, havet och allt som finns däri, han som bevarar sanning i evighet. Han som skipar rätt åt de förorättade och ger mat åt de hungriga, Herren löser de fångna. Herren reser upp de fallna, Herren ger vishet åt de blinda, Herren älskar de rättfärdiga. Herren bevarar främlingarna, den föräldralöse och änkan skall han ta sig an, men syndares väg förgör han. Herren ska regera för evigt, din Gud, Sion, från släkte till släkte.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 146'),
    PrayerSection(type: SectionType.body,
        text: 'Lova Herren, ty det är gott med en psalm, för vår Gud må lovsången vara ljuv. Herren bygger Jerusalem, och Israels skingrade samlar han ihop. Herren helar dem som har förkrossade hjärtan och förbinder deras sår. Han räknar stjärnornas mängd och kallar dem alla vid namn. Stor är vår Herre, och stor är hans kraft, och hans förstånd är omätligt. Herren lyfter de milda, men han förödmjukar syndarna ända till jorden. Stäm upp för Herren med tacksägelse, spela för vår Gud på harpa, han som kläder himlen med moln, som bereder regnet för jorden, som låter gräs spira på bergen och grönska till människans tjänst, som ger föda åt boskapen och åt korparnas ungar som ropar till honom. Han har inte sin glädje i hästens styrka, han finner inte behag i mannens benstyrka. Herren har behag i dem som fruktar honom, i dem som hoppas på hans barmhärtighet.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Psalm 147'),
    PrayerSection(type: SectionType.body,
        text: 'Prisa Herren, Jerusalem; prisa din Gud, Sion. Ty han har stärkt bommarna på dina portar, han har välsignat dina söner i dig. Han som fastställer dina gränser till frid och mättar dig med vetets fett. Han som sänder sitt ord till jorden; snabbt löper hans ord. Han som ger snö som ull, som strör rimfrost som aska. Han kastar hagel som smulor; inför hans köld, vem kan bestå? Han sänder sitt ord och smälter dem; hans vind blåser och vattnen flödar. Han förkunnar sitt ord för Jakob, sina stadgar och domar för Israel. Så har han inte gjort med något folk, och sina domar har han inte gjort kända för dem.'),
    PrayerSection(type: SectionType.halleluja, text: 'Halleluja'),

    PrayerSection(type: SectionType.subtitle, text: 'Lukasevangeliet 2:25–32 – Simeons lovsång'),
    PrayerSection(type: SectionType.body,
        text: 'I Jerusalem fanns en man som hette Simeon. Han var rättfärdig och gudfruktig och väntade på Israels tröst, och den helige Ande var över honom. Av den helige Ande hade han fått en uppenbarelse att han inte skulle se döden förrän han sett Herrens Smorde. Ledd av Anden kom han till templet, och när föräldrarna bar in barnet Jesus för att göra med honom som man brukade enligt lagen, tog han honom i sina armar och prisade Gud och sade: "Nu, min Herre, låter Du din tjänare fara i frid, efter ditt ord, ty mina ögon har sett din frälsning, vilken Du har berett inför alla folk; ett ljus med uppenbarelse för hednafolken och härlighet åt ditt folk Israel."'),

    PrayerSection(type: SectionType.subtitle, text: 'Böndelar – Nattens reflektion'),
    PrayerSection(type: SectionType.body,
        text: 'Se, jag är beredd att stå inför den rättvise Domaren, förskräckt och darrande över mina många synder, ty det liv som tillbringats i nöjen förtjänar fördömelse. Men omvänd dig, o min själ, så länge du bor på jorden, för stoftet i graven lovsjunger inte. Och bland de döda finns ingen som minns, och i dödsriket finns ingen som tackar. Res dig därför upp ur lättjans sömn och åkalla Frälsaren med omvändelse, sägande: O Gud, förbarma Dig över mig och fräls mig.'),
    PrayerSection(type: SectionType.response, text: 'Ära åt Fadern och Sonen och den Helige Ande.'),
    PrayerSection(type: SectionType.body,
        text: 'Om livet vore beständigt och denna värld evig, skulle du, o min själ, ha en giltig ursäkt. Men när dina onda gärningar och dina skamliga dåd blottas inför den rättvise Domaren, vilket svar skall du då ge, medan du ligger utbredd på syndernas bädd och är försumlig i att tygla kroppen? O Kristus, vår Gud, för din fruktansvärda domstol bävar jag, och inför strålglansen av din gudomlighet häpnar jag. Jag, den eländige och befläckade, som ligger på min bädd, försumlig i mitt liv. Men jag tar tullindrivarens förebild, slår mig för bröstet och säger: O Gud, förlåt mig, ty jag är en syndare.'),
    PrayerSection(type: SectionType.greek, text: 'Nu och alltid och i evigheternas evigheter. Amen.'),
    PrayerSection(type: SectionType.body,
        text: 'O obefläckade jungfrun, hjälp mig, jag som är din tjänare, och låt de onda tankarna drivas bort ifrån mig, och väck min själ så att den må be och vaka, ty den har sjunkit i djup sömn. För du är en mäktig, barmhärtig och hjälpande Moder, Moder till Livets Källa, min Konung och min Gud, Jesus Kristus, mitt hopp.'),

    PrayerSection(type: SectionType.subtitle, text: 'Giv i Din godhet'),
    PrayerSection(type: SectionType.body,
        text: 'Giv i Din godhet, o Herre, att bevara oss denna dag utan synd. Välsignad är Du, o Herre, våra fäders Gud, och storligen välsignad, och Ditt heliga namn är fullt av härlighet till evighet. Amen. Må Din barmhärtighet vara över oss, o Herre, såsom vår förtröstan är på Dig. Ty allas ögon hoppas på Dig, och Du är den som ger dem deras föda i rätt tid. Hör oss, o Gud, vår Frälsare; Du som är hoppet för jordens alla ändar. Och Du, o Herre, bevara oss och fräls oss från detta släkte och i evighet. Amen.'),
    PrayerSection(type: SectionType.body,
        text: 'Välsignad är Du, o Herre, lär mig Dina stadgar. Välsignad är Du, o Herre, ge mig att förstå Dina stadgar. Välsignad är Du, o Herre, upplys mig med Dina stadgar. O Herre, Din barmhärtighet varar till evighet. Förkasta inte Dina händers verk, o Herre, ty Du har blivit min tillflykt från släkte till släkte. Jag sökte Herren och sade: Förbarma Dig över mig och fräls min själ, ty jag har syndat mot Dig. O Herre, till Dig har jag tagit min tillflykt, så fräls mig och lär mig att göra Din vilja. Ty Du är min Gud, och hos Dig är livets källa, och i Ditt ljus, o Herre, skådar vi ljuset. Må Din barmhärtighet komma över dem som känner Dig, och Din rättfärdighet över dem som är uppriktiga i hjärtat. Dig tillkommer välsignelsen. Dig tillkommer lovsången. Dig tillkommer härligheten, o Fadern och Sonen och den Helige Ande, Du som är från begynnelsen, nu och till evighet. Amen. Det är gott att bekänna Herren och att lovsjunga Ditt namn, o Du den Högste, att förkunna Din barmhärtighet varje morgon och Din sanning varje natt.'),

    PrayerSection(type: SectionType.subtitle, text: 'Avlösningsbön'),
    PrayerSection(type: SectionType.body,
        text: 'O Herre, allt som vi har syndat mot Dig denna dag, vare sig genom handling, genom ord, genom tanke eller genom alla våra sinnen, förlåt och efterskänk oss dem för Ditt heliga namns skull, Du som är god och människoälskande. Skänk oss, o Gud, en fridfull natt och en ren sömn, fri från all oro. Sänd oss fridens ängel för att bevara oss från allt ont och från varje plåga och varje frestelse från fienden, genom nåden, välviljan och människokärleken hos Din enfödde Son, vår Herre, Gud och Frälsare Jesus Kristus, genom vilken Dig tillkommer äran, värdigheten och makten, med den Helige Ande, Livgivaren, som är av samma väsen som Du, nu och alltid och i evigheternas evigheter. Amen.'),

    ..._avslutning,
  ],
);

// ─── MASTER LIST ──────────────────────────────────────────────────────────────

const List<Prayer> allPrayers = [
  morgonbonen,
  tredjeTiman,
  elfteTiman,
  nattbonen,
];
