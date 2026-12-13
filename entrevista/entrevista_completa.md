Estem desenvolupant un sistema basat en el coneixement (SBC) per a una pràctica de l'assignatura d'Inteligència Artificial del nostre grau en Enginyeria Informàtica de la UPC. El nostre objectiu es poder generar programes personalitzats d'exercici per a persones de 65 anys o més, tenint certs factors en compte com l'edat, la condició física, certes malalties que puguin tenir, les limitacions de mobilitat, disponibilitat... Necessitem que actuis com un professional especialitzat en aquest àmbit, amb coneixements de geriatria, fisiologia de l'exercici i prevenció de riscos, entre altres. El sistema ha de generar programes de 3 a 7 dies, amb sessions de 30 a 90 minuts, estructurades en escalfament, part principal i tornada a la calma. Volem fer una entrevista estructurada amb tu per extreure coneixement expert i després poder utilitzarlo per formalitzar una ontologia àmplia i correcta i finalment desenvolupar el sistema expert. No volem codi ni una implementació informàtica. Necessitem criteris de decisió, justificacions i coneixement del domini. Diferencia les recomanacions generals de les situacions que requereixen una valoració individual per part d'un professional sanitari. Si algun criteri no està clarament establert, indica-ho.

## Pregunta 1:

Si haguessis de dissenyar un programa d'exercici físic personalitzat per a una persona de més de 65 anys, quin procés seguiries, des de la primera avaluació fins a la construcció del programa? Específicament, quina informació en concret de la persona necessitaries abans de començar a dissenyar el pla en concret?

## Resposta 1. Procés d'avaluació i disseny d'un programa d'exercici físic personalitzat

El disseny d'un programa d'exercici físic per a persones de 65 anys o més ha de partir d'una avaluació multidimensional de la persona. L'edat cronològica, per si sola, no és un indicador suficient per determinar quins exercicis són adequats ni amb quina intensitat s'han de realitzar. Dues persones de 75 anys poden presentar capacitats funcionals, necessitats i riscos completament diferents.

Des de la perspectiva de la geriatria i la fisiologia de l'exercici, la prioritat ha de ser preservar o millorar l'autonomia funcional, reduir el risc de caigudes, mantenir la salut física i afavorir la qualitat de vida, sempre garantint la seguretat de la persona.

Plantejaria el procés en sis fases consecutives:

1. Recollida d'informació personal, clínica i funcional
2. Avaluació de riscos i contraindicacions
3. Determinació del perfil funcional
4. Definició i priorització dels objectius
5. Prescripció i distribució dels exercicis
6. Seguiment, avaluació i adaptació del programa

### 1. Recollida d'informació de la persona

Dividiria la informació necessària en diferents dimensions. És important que el sistema no es limiti a identificar malalties, sinó que també sigui capaç d'identificar les conseqüències funcionals que aquestes tenen sobre cada persona.

#### 1.1. Característiques personals i antropomètriques

| Informació | Justificació | Prioritat |
| --- | --- | --- |
| Edat | Contextualitzar el procés d'envelliment i les necessitats generals. | Alta |
| Sexe biològic | Pot aportar informació complementària sobre determinats factors de risc. | Complementària |
| Pes | Adaptar determinats exercicis, càrregues i impactes. | Mitjana |
| Alçada | Contextualitzar les característiques antropomètriques. | Mitjana |
| IMC | Indicador orientatiu de l'estat ponderal, amb limitacions en població geriàtrica. | Complementària |
| Pèrdua de pes involuntària recent | Possible indicador de fragilitat o deteriorament de la salut. | Alta |

No establiria restriccions estrictes únicament a partir de l'edat. Tampoc utilitzaria l'IMC com a indicador directe de la condició física, ja que no diferencia adequadament la massa muscular de la massa grassa.

#### 1.2. Estat de salut i antecedents mèdics

Aquesta és una de les dimensions més importants per garantir la seguretat del programa.

| Categoria | Informació que cal recollir |
| --- | --- |
| Cardiovascular | Hipertensió, cardiopaties, arrítmies, insuficiència cardíaca, antecedents d'infart. |
| Metabòlica | Diabetis, alteracions metabòliques, obesitat. |
| Respiratòria | Asma, MPOC, dificultats respiratòries. |
| Musculoesquelètica | Artrosi, artritis, osteoporosi, sarcopènia, lesions musculars i articulars. |
| Neurològica | Parkinson, antecedents d'ictus, neuropaties, alteracions de la coordinació. |
| Cognitiva | Deteriorament cognitiu, demència, dificultats per comprendre instruccions. |
| Sensorial | Limitacions visuals, auditives o propioceptives. |
| Antecedents quirúrgics | Operacions recents, pròtesis, períodes de rehabilitació. |
| Simptomatologia | Dolor, marejos, fatiga excessiva, dificultat respiratòria, pèrdues de consciència. |

Per a cada malaltia identificada, intentaria obtenir informació addicional:

- Grau de severitat conegut.
- Estat actual: controlada, no controlada, descompensada o desconeguda.
- Símptomes associats.
- Limitacions funcionals derivades.
- Tractament actual.
- Restriccions o indicacions establertes per professionals sanitaris.

La presència d'una malaltia no implica necessàriament una contraindicació per fer exercici. En molts casos, l'exercici és precisament una intervenció beneficiosa, sempre que estigui correctament adaptat.

Per exemple, dues persones amb artrosi de genoll poden requerir programes completament diferents segons el dolor, la mobilitat articular i la capacitat de caminar.

#### 1.3. Medicació

La medicació pot modificar la resposta fisiològica a l'exercici i, per tant, els criteris de prescripció.

| Medicació | Possible implicació |
| --- | --- |
| Betabloquejants | Alteració de la resposta de la freqüència cardíaca a l'esforç. |
| Antihipertensius | Possibilitat de marejos o hipotensió. |
| Insulina i determinats antidiabètics | Risc d'hipoglucèmia durant o després de l'exercici. |
| Anticoagulants | Major risc de complicacions hemorràgiques davant traumatismes. |
| Sedants | Possible afectació de l'equilibri i la coordinació. |
| Diürètics | Possibles alteracions de la hidratació i dels electròlits. |

El sistema no hauria de recomanar modificacions de la medicació. Únicament hauria de considerar-ne les implicacions sobre l'exercici i identificar situacions que requereixen supervisió professional.

#### 1.4. Condició física i nivell d'activitat

Distingiria clarament entre el nivell d'activitat física habitual i la capacitat física actual. Són conceptes relacionats, però no equivalents.

| Informació | Possibles valors qualitatius |
| --- | --- |
| Activitat física habitual | Sedentària, poc activa, activa, molt activa. |
| Experiència prèvia amb exercici | Nul·la, baixa, moderada, elevada. |
| Resistència cardiorespiratòria | Baixa, moderada, elevada. |
| Força muscular | Baixa, moderada, elevada. |
| Flexibilitat | Limitada, moderada, conservada. |
| Equilibri | Deficient, moderat, bo. |
| Coordinació | Deficient, moderada, bona. |
| Tolerància a l'esforç | Baixa, moderada, elevada. |
| Fatiga habitual | Baixa, moderada, elevada. |

Aquestes categories qualitatives poden ser útils per al vostre sistema, però no constitueixen una classificació clínica universal. Caldria definir criteris explícits per assignar-les.

Per obtenir informació més objectiva, es poden utilitzar proves funcionals validades:

| Prova | Capacitat avaluada |
| --- | --- |
| Timed Up and Go (TUG) | Mobilitat funcional i equilibri dinàmic. |
| 30-Second Chair Stand Test | Força funcional de les extremitats inferiors. |
| Velocitat de la marxa | Capacitat de desplaçament. |
| Força de prensió manual | Força muscular i possible deteriorament funcional. |
| Short Physical Performance Battery (SPPB) | Rendiment físic global de les extremitats inferiors. |
| Test de la marxa de sis minuts | Capacitat funcional de resistència. |

Aquest tipus de proves s'utilitza en l'avaluació funcional geriàtrica i en la prevenció de caigudes. Algunes requereixen supervisió i condicions d'aplicació adequades. CDC+2


Si no es disposa dels resultats d'aquestes proves, es poden formular preguntes sobre activitats quotidianes, tot assumint que l'avaluació serà menys precisa.

#### 1.5. Mobilitat i autonomia funcional

Consideraria aquesta dimensió especialment rellevant, fins i tot per sobre de l'edat cronològica.

Preguntaria si la persona és capaç de:

- Caminar sense assistència.
- Caminar durant deu minuts seguits.
- Pujar i baixar escales.
- Aixecar-se d'una cadira sense utilitzar els braços.
- Mantenir-se dreta sense suport.
- Ajupir-se i recuperar la posició vertical.
- Aixecar els braços per sobre del cap.
- Estirar-se a terra i tornar-se a aixecar.
- Realitzar les activitats quotidianes de manera autònoma.

També recolliria l'ús de productes de suport, com ara bastons, caminadors o cadires de rodes.

Una possible classificació funcional orientativa seria:

| Perfil | Característiques |
| --- | --- |
| Autònom | Realitza activitats quotidianes i es desplaça sense assistència. |
| Autònom amb limitacions | Manté l'autonomia, però presenta dificultats en determinats moviments. |
| Parcialment dependent | Necessita assistència o productes de suport en algunes activitats. |
| Altament dependent | Presenta limitacions importants i necessita assistència habitual. |

Aquesta classificació és una proposta conceptual per al vostre domini, no una escala clínica validada.

#### 1.6. Risc de caigudes i fragilitat

Caldria recollir informació específica sobre les caigudes i els factors que les poden provocar.

| Informació | Utilitat |
| --- | --- |
| Caigudes durant els darrers 12 mesos | Identificar antecedents de risc. |
| Nombre de caigudes | Detectar recurrència. |
| Lesions derivades de caigudes | Valorar-ne les conseqüències. |
| Por de caure | Identificar possibles barreres psicològiques. |
| Inestabilitat durant la marxa | Adaptar exercicis d'equilibri. |
| Marejos habituals | Identificar possibles riscos clínics. |
| Debilitat muscular | Detectar necessitats de reforç muscular. |
| Pèrdua de pes involuntària | Possible indicador de fragilitat. |
| Esgotament habitual | Adaptar la càrrega i la recuperació. |

La fragilitat no s'hauria d'inferir exclusivament a partir de l'edat. Existeixen instruments específics per avaluar-la, com el fenotip de fragilitat de Fried o la Clinical Frailty Scale.

Un risc elevat de caigudes no significa que s'hagin d'eliminar els exercicis d'equilibri. Al contrari, aquests poden ser prioritaris, però s'han de dur a terme amb les adaptacions i la supervisió necessàries.

#### 1.7. Objectius personals

El programa ha de respondre tant a les necessitats objectives de la persona com a les seves preferències.

| Objectiu | Capacitat que cal potenciar principalment |
| --- | --- |
| Mantenir l'autonomia | Capacitat funcional global. |
| Millorar la resistència | Capacitat cardiorespiratòria. |
| Augmentar la força | Força muscular. |
| Prevenir caigudes | Equilibri, força i coordinació. |
| Millorar la mobilitat | Mobilitat articular i capacitat funcional. |
| Preservar la salut òssia | Força i activitats de càrrega adaptades. |
| Controlar el pes corporal | Activitat aeròbica i força. |
| Millorar el benestar emocional | Activitat física agradable i sostenible. |
| Facilitar activitats quotidianes | Entrenament funcional específic. |

La persona pot tenir múltiples objectius simultàniament. Recomanaria distingir entre objectius principals, secundaris i necessitats detectades durant l'avaluació.

#### 1.8. Disponibilitat, recursos i preferències

Finalment, necessitaria informació sobre les possibilitats reals de la persona per seguir el programa.

| Informació | Possibles valors |
| --- | --- |
| Dies disponibles | De 3 a 7 dies setmanals. |
| Temps disponible per sessió | De 30 a 90 minuts. |
| Entorn d'entrenament | Domicili, gimnàs, exterior, piscina. |
| Material disponible | Cadira, bandes elàstiques, peses, màquines, etc. |
| Supervisió disponible | Individual, familiar, professional, sense supervisió. |
| Preferències d'activitat | Caminar, ballar, bicicleta, natació, etc. |
| Exercicis que no li agraden | Activitats que convé evitar quan hi ha alternatives equivalents. |
| Motivació | Baixa, moderada, elevada. |
| Barreres | Econòmiques, físiques, psicològiques, ambientals o socials. |

La disponibilitat no equival a la capacitat. Que una persona disposi de 90 minuts diaris no significa que sigui capaç de tolerar aquesta durada d'exercici.

### 2. Avaluació de riscos i contraindicacions

Abans de seleccionar els exercicis, determinaria si la persona pot iniciar un programa de manera segura.

Proposaria diferenciar quatre situacions:
Apte per a exercici general

Persona sense símptomes d'alarma ni contraindicacions conegudes, que pot iniciar un programa adequat al seu nivell.
Apte amb adaptacions

Persona amb patologies estables o limitacions conegudes que requereixen modificar determinats exercicis, intensitats o condicions d'execució.
Requereix valoració professional prèvia

Persona amb factors de risc, símptomes no estudiats, patologies no estabilitzades o limitacions que no permeten determinar un programa segur.
Cal ajornar l'exercici

Persona amb una situació clínica aguda o símptomes d'alarma que requereixen atenció sanitària.
Aquestes quatre categories són una proposta de classificació operativa per al sistema expert, no una escala clínica oficial.

Alguns exemples de situacions que requereixen ajornar l'exercici o obtenir una valoració sanitària són:

- Dolor toràcic de possible origen cardíac.
- Dificultat respiratòria intensa o inesperada.
- Síncopes o pèrdues de consciència.
- Malaltia cardíaca descompensada.
- Infeccions agudes amb febre.
- Fractures recents sense autorització per reprendre l'activitat.
- Alteracions greus o simptomàtiques de la pressió arterial o la glucèmia.

Davant de símptomes aguts potencialment greus, cal buscar atenció sanitària urgent.

No considero necessari exigir una autorització mèdica a totes les persones majors de 65 anys pel simple fet de tenir aquesta edat. El cribratge previ ha de considerar l'activitat habitual, les malalties conegudes, els símptomes i la intensitat prevista. PubMed Central (PMC)+1


### 3. Determinació del perfil funcional

Un cop recopilada la informació i avaluats els riscos, construiria un perfil multidimensional de la persona.

Aquest perfil hauria de representar, com a mínim, la capacitat física, la mobilitat, l'autonomia, les limitacions, els riscos i la tolerància prevista a l'exercici.

Per exemple:
Persona A
80 anysForça
Resistència
Mobilitat
Equilibri
Autonomia
Activa, autònoma i sense limitacions significatives.
Persona B
67 anysForça
Resistència
Mobilitat
Equilibri
Autonomia
Sedentària, amb artrosi i dificultats de mobilitat.
Exemple fictici amb valors qualitatius il·lustratius, no corresponents a una escala clínica validada.La persona A, malgrat tenir tretze anys més, podria tolerar un programa considerablement més exigent que la persona B.

Per això, evitaria classificar les persones exclusivament en perfils basats en l'edat o en un únic nivell de condició física. Una mateixa persona pot tenir una força muscular elevada, però un equilibri deficient.

### 4. Definició i priorització dels objectius

Els objectius haurien de seguir una jerarquia de prioritats quan entrin en conflicte.

| Ordre | Prioritat |
| --- | --- |
| 1 | Garantir la seguretat de la persona. |
| 2 | Respectar les contraindicacions i restriccions mèdiques. |
| 3 | Preservar o recuperar l'autonomia funcional. |
| 4 | Atendre les deficiències físiques i els factors de risc detectats. |
| 5 | Satisfer els objectius personals. |
| 6 | Maximitzar els beneficis físics generals. |

Aquesta jerarquia és una proposta de decisió basada en criteris de seguretat i funcionalitat, no un ordre universal establert per una guia clínica.

Per exemple, si una persona vol perdre pes, però presenta debilitat muscular i risc elevat de caigudes, no centraria tot el programa en exercici aeròbic. També donaria una importància considerable a la força i l'equilibri.

Les preferències personals s'haurien de respectar sempre que siguin compatibles amb la seguretat i les necessitats funcionals.

### 5. Construcció del programa d'exercici

Utilitzaria el principi FITT-VP, habitual en la prescripció de l'exercici físic.

| Component | Significat |
| --- | --- |
| F — Freqüència | Nombre de sessions setmanals. |
| I — Intensitat | Grau d'esforç requerit. |
| T — Temps | Durada de l'activitat. |
| T — Tipus | Modalitat d'exercici. |
| V — Volum | Quantitat total d'exercici. |
| P — Progressió | Evolució de les càrregues al llarg del temps. |

#### 5.1. Selecció de les modalitats

Un programa per a persones grans hauria de tendir a ser multicomponent.

| Modalitat | Benefici principal |
| --- | --- |
| Exercici aeròbic | Resistència i salut cardiovascular. |
| Força muscular | Preservació muscular i autonomia. |
| Equilibri | Prevenció de caigudes. |
| Flexibilitat | Manteniment del rang de moviment. |
| Mobilitat articular | Facilitació dels moviments quotidians. |
| Coordinació | Control motor. |
| Exercici funcional | Millora de les activitats de la vida diària. |

Com a recomanació general, l'OMS estableix els objectius setmanals següents per a persones de 65 anys o més:
Activitat aeròbica moderada150–300 min
Setmanals
Alternativa aeròbica vigorosa75–150 min
Setmanals
Enfortiment muscular≥ 2 dies
Per setmana
Exercici multicomponent amb força i equilibri≥ 3 dies
Per setmana
També és possible combinar activitat aeròbica moderada i vigorosa de manera equivalent. Aquestes recomanacions són objectius generals de salut, no càrregues inicials obligatòries per a totes les persones. CNIB+2


#### 5.2. Estructuració de les sessions

Cada sessió hauria de contenir tres fases diferenciades.
Exemple orientatiu d'una sessió de 60 minuts
10'
40 min
10'
Escalfament
Activació progressiva, mobilitat articular i preparació muscular i cardiovascular.
Part principal
Exercicis seleccionats segons les necessitats, les capacitats i els objectius.
Tornada a la calma
Reducció progressiva de l'esforç, mobilitat suau, respiració i estiraments adequats.
No existeix una proporció temporal universalment òptima entre les tres fases.

Com a punt de partida orientatiu:

| Durada total | Escalfament | Part principal | Tornada a la calma |
| --- | --- | --- | --- |
| 30 minuts | 5 min | 20 min | 5 min |
| 45 minuts | 10 min | 30 min | 5 min |
| 60 minuts | 10 min | 40 min | 10 min |
| 75 minuts | 10 min | 55 min | 10 min |
| 90 minuts | 15 min | 60 min | 15 min |

Aquests repartiments són exemples de planificació, no prescripcions clíniques fixes. Una persona amb baixa tolerància a l'esforç pot necessitar més temps de preparació, pauses i recuperació.

#### 5.3. Distribució setmanal

El nombre de dies disponibles ha de determinar la distribució del programa, però no necessàriament la seva càrrega total.

Una persona que entrena set dies no hauria de realitzar obligatòriament set sessions exigents. Alguns dies poden estar destinats a activitats suaus, mobilitat o recuperació activa.

També cal tenir en compte la recuperació dels grups musculars treballats i evitar l'acumulació excessiva de fatiga.

Hi ha una consideració important respecte als requisits del vostre sistema: no totes les persones grans poden tolerar inicialment sessions de 30 minuts. En aquests casos, es podrien dividir les activitats en blocs més curts, incorporar descansos o indicar que la persona queda fora de l'àmbit de prescripció automàtica del sistema.

No s'hauria de forçar el compliment d'una restricció informàtica per sobre d'una necessitat fisiològica.

### 6. Seguiment i adaptació del programa

Un programa personalitzat no hauria de considerar-se immutable. Caldria revisar-lo periòdicament en funció de l'evolució de la persona.

Els principals indicadors de seguiment serien el compliment de les sessions, l'esforç percebut, l'aparició de dolor, la fatiga posterior, la recuperació, les millores funcionals, els canvis en l'estat de salut i la satisfacció personal.

Les possibles decisions serien mantenir el programa, incrementar-ne progressivament la dificultat, reduir-ne la càrrega, substituir determinats exercicis o interrompre'l fins a obtenir una valoració professional.

La progressió hauria de dependre de la resposta individual a l'exercici, no exclusivament del temps transcorregut des de l'inici del programa.

### 7. Informació mínima imprescindible

Si hagués de reduir tota l'avaluació anterior a un conjunt mínim d'informació per poder generar un programa inicial, exigiria les dimensions següents:

| Dimensió | Informació imprescindible |
| --- | --- |
| Personal | Edat. |
| Clínica | Malalties, estat de control, símptomes i restriccions mèdiques. |
| Farmacològica | Medicació amb implicacions sobre l'exercici. |
| Activitat física | Nivell d'activitat habitual i experiència prèvia. |
| Condició física | Força, resistència i tolerància a l'esforç. |
| Mobilitat | Limitacions de moviment i necessitat de suport. |
| Autonomia | Capacitat per realitzar activitats quotidianes. |
| Equilibri | Estabilitat i antecedents de caigudes. |
| Objectius | Necessitats i objectius personals. |
| Disponibilitat | Dies i temps disponible. |
| Recursos | Material, entorn i supervisió. |
| Preferències | Activitats preferides i activitats rebutjades. |

És especialment important diferenciar un valor negatiu d'un valor desconegut. Per exemple, desconèixer si una persona té antecedents cardíacs no és equivalent a saber que no en té. Si falta informació crítica per garantir la seguretat, el sistema no hauria d'assumir automàticament l'absència de risc.

### 8. Grau de certesa del coneixement

De cara a formalitzar posteriorment el coneixement del domini, distingiria tres categories:

| Tipus de coneixement | Exemples |
| --- | --- |
| Recomanacions amb suport científic | Beneficis de la força, prevenció de caigudes, objectius generals d'activitat física. |
| Criteris orientatius adaptables | Distribució temporal de les sessions, categories qualitatives de condició física, priorització dels objectius. |
| Decisions que requereixen valoració individual | Exercici davant de patologies descompensades, fragilitat greu, rehabilitació, símptomes d'alarma o interaccions clíniques complexes. |

Les fonts de referència principals per a aquesta resposta són les directrius de l'OMS sobre activitat física, el consens internacional sobre exercici físic en persones grans (ICFSR) i els recursos clínics STEADI de prevenció de caigudes.

La informació aportada serveix per a l'extracció de coneixement del vostre SBC, però no substitueix la validació del sistema per part d'un professional sanitari qualificat.

El principi fonamental que hauria de governar tot el procés és adaptar l'exercici a la persona, i no la persona a l'exercici. L'edat contextualitza la prescripció; la capacitat funcional, l'estat de salut i els riscos en determinen les possibilitats, mentre que els objectius i les preferències en defineixen l'orientació.

Gràcies per l'explicació. Ens ha quedat clar que hi ha molts factors que poden influir en el programa, però també ens preocupa que el qüestionari acabi sent massa extens o que demanem informació que la persona no sabrà respondre. Ens interessen més respostes més curtes i al gra, abans que una resposta molt àmplia que tingui més informació general de la necessària.

Com que volem desenvolupar un sistema relativament senzill, volem identificar quines preguntes són realment imprescindibles per poder generar un programa inicial d'exercici físic per a una persona de més de 65 anys.


## Pregunta 2:


Si haguessis de reduir l'avaluació inicial a un qüestionari d'unes 10-12 preguntes que la mateixa persona pogués respondre sense ajuda professional, quines escolliries?

Per a cada pregunta, indica quines opcions de resposta proposaries, per què és important i com podria afectar el programa d'exercicis.

També ens interessa saber quines respostes haurien d'impedir que el sistema generés automàticament un programa i recomanar una valoració professional.

No cal que proposis preguntes que requereixin proves mèdiques o mesures que l'usuari habitualment no tingui disponibles.

## Resposta 2. Qüestionari inicial simplificat

Proposaria un qüestionari de 12 preguntes, formulades amb un llenguatge senzill i amb respostes majoritàriament tancades. Prioritzaria la seguretat, la capacitat funcional i la disponibilitat de la persona, evitant informació que no tingui una influència significativa sobre el programa inicial.

### 1. Preguntes imprescindibles

| Pregunta | Opcions de resposta | Justificació i influència sobre el programa |
| --- | --- | --- |
| 1. Quants anys tens? | Edat en anys. | Contextualitza el perfil, però no determina directament la intensitat ni els exercicis. |
| 2. Amb quina freqüència fas activitat física actualment? | Mai o gairebé mai; 1-2 dies/setmana; 3-4 dies; 5 o més dies. | Orienta el volum inicial, la intensitat i la progressió. |
| 3. Tens alguna malaltia diagnosticada? | Cap; hipertensió; malaltia cardíaca; diabetis; artrosi/artritis; osteoporosi; malaltia respiratòria; malaltia neurològica; altres; no ho sé. Selecció múltiple. | Permet identificar precaucions, adaptacions i possibles contraindicacions. |
| 4. Les teves malalties estan controlades i tens alguna restricció mèdica per fer exercici? | Controlades i sense restriccions; controlades amb restriccions; no controlades; no ho sé; no tinc malalties. | Determina si és possible generar un programa automàticament. |
| 5. Presentes algun símptoma d'alarma o problema de salut recent? | Cap; dolor al pit; marejos importants; desmais; dificultat respiratòria inusual; malaltia aguda amb febre; lesió o operació recent no recuperada. Selecció múltiple. | Identifica situacions en què iniciar un programa podria ser perillós. |
| 6. Prens medicació que pugui afectar l'exercici? | Cap; medicació per al cor o la pressió arterial; medicació per a la diabetis; anticoagulants; sedants; altres; no ho sé. Selecció múltiple. | Permet incorporar precaucions relatives a la intensitat, l'equilibri o la glucèmia. |
| 7. Com et desplaces habitualment? | Camino sense dificultat; camino amb dificultat; utilitzo bastó o caminador; necessito ajuda d'una altra persona; utilitzo cadira de rodes. | Determina els exercicis compatibles, les posicions d'execució i la necessitat de suport. |
| 8. Quines activitats pots fer sense ajuda? | Caminar 10 minuts seguits; pujar un tram d'escales; aixecar-me d'una cadira sense utilitzar els braços; cap de les anteriors. Selecció múltiple. | Permet estimar indirectament la força funcional, la resistència i l'autonomia. |
| 9. Has caigut durant els darrers 12 mesos o tens problemes d'equilibri? | Cap caiguda ni problemes; problemes d'equilibri sense caigudes; una caiguda sense lesió; una caiguda amb lesió; dues o més caigudes. | Determina la prioritat dels exercicis d'equilibri i les mesures de seguretat. |
| 10. Què vols aconseguir amb l'exercici? | Mantenir la salut; millorar la força; millorar la resistència; millorar la mobilitat; millorar l'equilibri; mantenir l'autonomia; controlar el pes. Selecció múltiple. | Determina la priorització de les modalitats d'exercici. |
| 11. Quants dies a la setmana pots dedicar a fer exercici? | De 3 a 7 dies. | Determina la distribució setmanal del programa. |
| 12. Quant de temps tens disponible per sessió? | 30, 45, 60, 75 o 90 minuts. | Determina la durada màxima de cada sessió, però no l'esforç que necessàriament ha de realitzar la persona. |

A la pregunta 3 també inclouria les malalties renals i els antecedents d'ictus. A les preguntes funcionals (7-9), incorporaria l'opció «No ho sé». Les activitats de la pregunta 8 s'han de respondre segons l'experiència habitual, sense necessitat de provar-les en aquell moment.

### 2. Criteris que impedirien generar un programa automàticament

Distingiria entre tres nivells de decisió:

| Resposta o combinació de respostes | Decisió |
| --- | --- |
| Dolor toràcic, desmais o dificultat respiratòria anormal. | Bloquejar |
| Malaltia no controlada o descompensada. | Bloquejar |
| Restriccions mèdiques desconegudes o incompatibles amb el programa. | Bloquejar |
| Lesió o operació recent sense recuperació completa ni autorització professional. | Bloquejar |
| Persona inactiva amb malaltia cardiovascular, diabetis o malaltia renal, sense valoració prèvia. | Bloquejar |
| Dues o més caigudes durant l'últim any o una caiguda amb lesió. | Bloquejar |
| Dependència física important sense supervisió adequada. | Bloquejar |
| Informació clínica imprescindible desconeguda. | Bloquejar |
| Malaltia estable compatible amb l'exercici i sense altres factors de bloqueig. | Adaptar |
| Ús de bastó o caminador sense altres factors de risc importants. | Adaptar |
| Problemes lleus d'equilibri o mobilitat. | Adaptar |
| Condició física baixa o sedentarisme sense contraindicacions. | Adaptar |
| Absència de riscos i limitacions significatives. | Generar |

El bloqueig implica recomanar una valoració professional abans de generar el programa. En cas de símptomes aguts potencialment greus, cal indicar que es busqui atenció sanitària urgent.

Els criteris de cribratge cardiovascular es basen en les recomanacions de l'ACSM, mentre que els relacionats amb les caigudes segueixen els criteris generals del programa STEADI dels CDC. DOI+3


Els bloquejos proposats són deliberadament conservadors, tenint en compte que el vostre sistema no disposarà de supervisió clínica. No impliquen que aquestes persones siguin incapaces de fer exercici.

### 3. Informació que no considero imprescindible

Per mantenir el sistema relativament senzill, prescindiria inicialment de:

- Pes, alçada i IMC.
- Sexe biològic.
- Freqüència cardíaca i pressió arterial.
- Proves objectives de força i resistència.
- Classificacions clíniques de fragilitat.
- Historial mèdic detallat.

També assumiria que el programa es desenvolupa al domicili o a l'exterior, sense necessitat de material esportiu especialitzat. Si voleu incorporar exercicis amb equipament, caldria preguntar pels recursos disponibles.

### 4. Consideracions importants

No existeix un qüestionari universal de dotze preguntes que permeti garantir completament la seguretat d'una prescripció d'exercici. El qüestionari proposat és una simplificació específica per al vostre sistema, no un instrument clínic validat.

Recomanaria limitar els programes automàtics inicials a intensitats lleugeres o moderades, amb una progressió gradual.

Finalment, no establiria cap edat màxima ni utilitzaria l'edat avançada com a criteri de bloqueig per si mateixa. La capacitat funcional i l'estat de salut són factors molt més determinants.

Gràcies, aquest qüestionari ens sembla una bona base per al sistema.

Hi ha un aspecte que ens agradaria aclarir abans de continuar. Has proposat bloquejar la generació del programa en determinades situacions, però ens preocupa que alguns criteris siguin massa generals.

Per exemple, una persona sedentària amb diabetis controlada, o una persona que ha patit dues caigudes lleus durant l'últim any, necessàriament hauria de quedar exclosa de qualsevol recomanació automàtica?


## Pregunta 3:


Ens podries concretar millor com distingiries entre les situacions en què podem generar un programa normal, les que requereixen adaptacions i les que necessiten una valoració professional prèvia?

Ens interessa especialment:

- Quines situacions consideraries motius de bloqueig inequívocs i quines dependrien d'altres factors.
- Com influeix que una malaltia estigui controlada o no.
- Com diferenciar problemes de mobilitat o equilibri que podem adaptar d'altres que requereixen supervisió.
- Què podem deduir de manera prudent de la medicació i de les restriccions mèdiques declarades per l'usuari.

Ens ajudaria que posessis exemples de perfils concrets i expliquessis les decisions que prendries.

Recorda que no disposem de proves clíniques ni de supervisió sanitària i que, si no podem garantir una recomanació prou segura, preferim no generar-la automàticament.

## Resposta 3. Criteris de seguretat, adaptació i bloqueig

No necessàriament. Una persona amb diabetis controlada o amb antecedents de caigudes pot beneficiar-se considerablement de l'exercici físic. Cal distingir entre tenir un factor de risc i presentar una contraindicació per fer exercici.

També cal diferenciar entre poder fer exercici i poder seguir un programa personalitzat generat automàticament sense supervisió professional.

Per al vostre sistema, mantindria tres categories de decisió:

| Categoria | Criteri general | Decisió |
| --- | --- | --- |
| Programa normal | Absència de riscos o limitacions significatives. | Generar un programa ajustat a la condició física. |
| Programa adaptat | Riscos coneguts, estables i gestionables mitjançant adaptacions. | Generar un programa amb restriccions específiques. |
| Valoració professional prèvia | Risc significatiu, situació clínica inestable o informació insuficient per determinar la seguretat. | No generar un programa automàticament. |

La tercera categoria no significa que la persona no pugui fer exercici, sinó que el sistema no disposa dels coneixements o de la informació necessaris per prescriure'l amb prou seguretat.

### 1. Motius de bloqueig

Distingiria entre els bloquejos directes i els que depenen de la combinació de diversos factors.

#### 1.1. Bloquejos directes

Consideraria que les situacions següents impedeixen generar automàticament un programa nou.

| Situació | Justificació |
| --- | --- |
| Dolor toràcic recent no estudiat. | Possible problema cardiovascular. |
| Desmais o pèrdues de consciència inexplicades. | Possible alteració cardiovascular o neurològica. |
| Dificultat respiratòria anormal en repòs o amb esforços mínims. | Possible compromís respiratori o cardiovascular. |
| Malaltia rellevant descompensada o no controlada. | Resposta a l'exercici potencialment imprevisible. |
| Malaltia aguda amb febre. | Necessitat de recuperació abans de reprendre l'exercici. |
| Lesió, fractura o operació recent sense recuperació o autorització professional. | Risc d'agreujar la lesió. |
| Prohibició mèdica explícita de fer exercici. | Cal respectar la indicació professional. |
| Incapacitat per executar exercicis de manera segura sense assistència, quan aquesta no està disponible. | Risc directe durant l'execució. |

Alguns bloquejos són temporals. Per exemple, una infecció aguda pot deixar de ser un impediment després de la recuperació. Davant de símptomes aguts potencialment greus, cal indicar que es busqui atenció sanitària urgent.

#### 1.2. Factors que no haurien de provocar un bloqueig automàtic per si sols

| Factor | Decisió habitual |
| --- | --- |
| Edat molt avançada. | Adaptar segons la capacitat funcional. |
| Sedentarisme. | Reduir la càrrega inicial. |
| Obesitat. | Adaptar impacte, càrrega i intensitat. |
| Hipertensió controlada. | Adaptar la intensitat. |
| Artrosi estable. | Adaptar moviments i càrregues. |
| Osteoporosi sense complicacions importants. | Evitar moviments i impactes inadequats. |
| Ús de bastó. | Incorporar exercicis amb suport estable. |
| Una caiguda lleu de causa coneguda. | Investigar-ne les circumstàncies i l'estabilitat actual. |
| Consum de medicació habitual. | Identificar-ne les implicacions específiques. |
| Força muscular reduïda. | Reduir la dificultat inicial. |

La decisió pot canviar quan coincideixen diversos factors o apareixen símptomes.

### 2. Influència de l'estat de les malalties

No classificaria una malaltia únicament segons si és present o absent. També consideraria el seu estat i les seves conseqüències.

| Estat | Interpretació | Decisió |
| --- | --- | --- |
| Controlada, sense símptomes ni limitacions | Situació aparentment estable. | Normal o adaptat, segons la patologia. |
| Controlada, amb limitacions conegudes | Situació estable amb necessitats específiques. | Adaptat. |
| Controlada, amb complicacions significatives | Pot requerir coneixement clínic especialitzat. | Valoració professional. |
| No controlada o descompensada | Risc potencialment elevat. | Bloqueig. |
| Estat desconegut | Informació insuficient. | Demanar aclariments o bloquejar si la informació és crítica. |

Criteris segons la malaltia

| Malaltia | Quan es podria adaptar | Quan requeriria valoració professional |
| --- | --- | --- |
| Hipertensió | Controlada i asimptomàtica. | No controlada o simptomàtica. |
| Diabetis | Controlada, sense complicacions rellevants i amb riscos farmacològics coneguts. | Hipoglucèmies recurrents, complicacions importants o tractament que no sap gestionar durant l'exercici. |
| Artrosi | Dolor estable i moviments tolerables. | Dolor intens, inflamació aguda o deteriorament funcional recent. |
| Osteoporosi | Sense fractures recents ni limitacions greus conegudes. | Fractures recents, fractures vertebrals o risc molt elevat de fractura. |
| Malaltia respiratòria | Estable i amb bona tolerància a activitats quotidianes. | Dificultat respiratòria anormal o empitjorament recent. |
| Malaltia cardíaca | Estable i amb exercici prèviament autoritzat i tolerat. | Persona inactiva sense valoració prèvia, símptomes o descompensació. |
| Malaltia neurològica | Estable, lleu i amb autonomia suficient. | Alteracions importants de l'equilibri, coordinació o control motor. |

El cas concret de la diabetis controlada
Existeixen diferències entre les recomanacions generals de cribratge de l'ACSM i les recomanacions específiques sobre diabetis.

L'American Diabetes Association considera que moltes persones asimptomàtiques, amb seguiment mèdic adequat, poden iniciar activitats lleugeres o moderades sense una autorització mèdica específica. Les recomanacions generals de l'ACSM són més conservadores amb les persones inactives que presenten malalties metabòliques conegudes. Diabetes Journals+2


Per tant, no bloquejaria una persona únicament pel fet de ser sedentària i diabètica. Abans, però, necessitaria conèixer el tipus de diabetis, les complicacions, el tractament i els antecedents d'hipoglucèmia.

Si el vostre qüestionari no permet obtenir aquesta informació, mantindria el bloqueig per prudència.

### 3. Mobilitat, equilibri i caigudes

El criteri principal hauria de ser la capacitat d'executar els exercicis de manera autònoma i segura.

| Situació | Decisió | Adaptació possible |
| --- | --- | --- |
| Mobilitat normal. | Normal. | Cap d'específica. |
| Mobilitat articular reduïda. | Adaptat. | Reduir l'amplitud dels moviments. |
| Dificultat lleu per caminar. | Adaptat. | Reduir distàncies i incorporar descansos. |
| Ús habitual i segur de bastó o caminador. | Adaptat. | Exercicis asseguts o amb suport estable. |
| Inestabilitat lleu sense caigudes. | Adaptat, si conserva l'autonomia. | Evitar exercicis d'equilibri sense suport. |
| Inestabilitat important o imprevisible. | Valoració professional. | — |
| Incapacitat per mantenir-se dret sense assistència humana. | Valoració professional. | — |
| Deteriorament recent de la mobilitat. | Valoració professional. | — |

Antecedents de caigudes

| Situació | Decisió proposada |
| --- | --- |
| Cap caiguda i bona estabilitat. | Normal. |
| Una caiguda accidental, sense lesió ni problemes persistents. | Adaptat, si la causa és coneguda i no hi ha altres indicadors de risc. |
| Una caiguda inexplicada. | Valoració professional. |
| Una caiguda amb lesió que ha requerit atenció sanitària. | Valoració professional. |
| Dues o més caigudes durant els darrers 12 mesos. | Valoració professional. |
| Caiguda associada a una pèrdua de consciència. | Valoració sanitària. |

Les directrius internacionals de prevenció de caigudes consideren les caigudes recurrents (dues o més en dotze mesos) un indicador de risc elevat que justifica una avaluació multifactorial. OUP Academic+1


En conseqüència, mantindria aquest criteri de bloqueig per al vostre sistema, encara que les dues caigudes hagin estat lleus, tret que la persona ja hagi estat valorada i disposi d'indicacions compatibles amb el programa.

Això no impedeix oferir informació general sobre els beneficis de l'activitat física i la prevenció de caigudes.

### 4. Medicació i restriccions mèdiques

La medicació s'hauria de tractar principalment com un modificador del risc, no com una contraindicació directa.

| Medicació | Risc potencial | Adaptació |
| --- | --- | --- |
| Betabloquejants | Resposta alterada de la freqüència cardíaca. | Utilitzar l'esforç percebut en lloc de la freqüència cardíaca com a referència principal. |
| Antihipertensius | Hipotensió i marejos. | Canvis posturals progressius. |
| Insulina i sulfonilurees | Hipoglucèmia. | Requerir que la persona disposi d'indicacions per gestionar aquest risc. |
| Anticoagulants | Conseqüències més greus de traumatismes. | Evitar exercicis amb risc elevat de caiguda o impacte. |
| Sedants | Somnolència i alteracions de l'equilibri. | Evitar exercicis que comprometin l'estabilitat. |
| Diürètics | Deshidratació o alteracions electrolítiques. | Incorporar pauses i respectar les indicacions mèdiques d'hidratació. |

La medicació desconeguda no hauria de provocar necessàriament un bloqueig, però sí quan impedeixi gestionar un risc clínic rellevant.

Respecte a les restriccions mèdiques, distingiria quatre situacions:

| Restricció | Decisió |
| --- | --- |
| No existeixen restriccions conegudes. | Continuar l'avaluació. |
| Restricció concreta i comprensible, com ara evitar salts. | Excloure els exercicis incompatibles. |
| Restricció que exigeix supervisió professional. | Bloquejar si no es disposa de supervisió. |
| Restricció desconeguda, ambigua o prohibició explícita. | Bloquejar fins a aclarir-la. |

El sistema no hauria d'interpretar una restricció mèdica ambigua ni modificar cap tractament farmacològic.

### 5. Exemples de perfils concrets


#### Perfil A — 82 anys


Persona activa, autònoma, sense malalties rellevants ni antecedents de caigudes.

Programa normal

L'edat avançada no justifica una reducció automàtica de la dificultat.

#### Perfil B — 68 anys


Persona sedentària, amb diabetis tipus 2 controlada, tractada únicament amb metformina, sense complicacions ni símptomes i amb seguiment mèdic adequat.

Programa adaptat

Exercicis inicialment lleugers, progressió gradual i treball de força amb càrregues baixes.

#### Perfil C — 74 anys


Persona amb artrosi de genoll, dolor lleu estable i ús habitual de bastó, sense caigudes.

Programa adaptat

Exercicis de baix impacte, amb suport estable i moviments dins del rang tolerable.

#### Perfil D — 71 anys


Persona autònoma, sense malalties conegudes, però amb dues caigudes lleus durant els darrers dotze mesos i sense valoració posterior.

Valoració professional prèvia

Les caigudes recurrents poden indicar alteracions funcionals no identificades.

#### Perfil E — 76 anys


Persona amb hipertensió controlada, tractament amb betabloquejants i bona mobilitat.

Programa adaptat

Control de la intensitat mitjançant l'esforç percebut, evitant esforços excessius.

#### Perfil F — 66 anys


Persona físicament activa que ha començat a experimentar dolor toràcic durant l'esforç.

Bloqueig

La bona condició física no compensa la presència d'un símptoma d'alarma.

### 6. Jerarquia de decisió recomanada

Proposaria aplicar els criteris en aquest ordre:
Quan coincideixin diverses malalties o limitacions, cal aplicar conjuntament les restriccions corresponents. Si són incompatibles entre si o no es pot trobar una combinació d'exercicis prou segura, cal bloquejar la generació.

No establiria un nombre màxim arbitrari de malalties ni una puntuació de risc sense validació científica.

### 7. Modificacions mínimes al qüestionari anterior

Per poder aplicar aquests criteris sense ampliar excessivament el qüestionari, incorporaria preguntes condicionals que només apareguin quan siguin necessàries:

- Si declara una malaltia: preguntar si presenta complicacions, símptomes o indicacions professionals sobre l'exercici.
- Si declara diabetis: preguntar pel tipus, el tractament i els antecedents d'hipoglucèmia.
- Si declara caigudes: preguntar per la causa, les conseqüències i si ha estat valorada posteriorment.
- Si declara limitacions de mobilitat: preguntar si pot fer exercicis asseguda o amb suport sense ajuda d'una altra persona.
- Si declara restriccions mèdiques: preguntar quins moviments o activitats té restringits.

Aquesta estructura permet mantenir un qüestionari curt per a les persones sense factors de risc i aprofundir únicament quan la situació ho requereix.

Com a principi general, un factor de risc hauria de provocar una adaptació sempre que el sistema disposi del coneixement suficient per gestionar-lo. En cas contrari, hauria de provocar un bloqueig. Els criteris operatius proposats són conservadors i específics per al vostre SBC; no constitueixen un protocol clínic validat ni garanteixen l'absència de risc.

Perfecte, crec que ja tenim una base suficient per entendre com avaluar la persona i identificar possibles riscos.

Ara ens agradaria centrar-nos en com classificar els usuaris per decidir quin tipus d'exercici necessiten.


## Pregunta 4:


Com classificaries les persones grans segons la seva condició física i autonomia funcional per poder recomanar programes d'exercici adaptats?

Ens interessa especialment:

1. Quines categories o nivells establiries i amb quins criteris assignaries una persona a cadascun.
2. Com determinaries si cal prioritzar resistència, força, equilibri o flexibilitat.
3. Com influeixen l'activitat habitual, la mobilitat i l'edat en aquestes decisions.

Ens seria útil que proposessis criteris qualitatius concrets que puguem aplicar a partir de les respostes del qüestionari, sense proves clíniques.

Respon en un màxim de 300 paraules, preferiblement amb una taula resum. Evita repetir informació sobre contraindicacions i seguretat que ja hem tractat.

## Resposta 4. Classificació segons la condició física i l'autonomia funcional

Proposaria una classificació en quatre nivells funcionals, complementada amb una identificació individual de les capacitats físiques que cal potenciar.

### 1. Nivells funcionals

| Nivell | Criteris d'assignació | Orientació del programa |
| --- | --- | --- |
| 1. Molt baix | Mobilitat molt limitada, dificultat per aixecar-se d'una cadira o caminar i autonomia reduïda. | Mobilitat, força funcional i exercicis asseguts. |
| 2. Baix | Persona sedentària amb autonomia conservada, però amb dificultats en algunes activitats quotidianes. | Força bàsica, resistència lleugera i equilibri. |
| 3. Moderat | Persona autònoma, capaç de caminar deu minuts, pujar escales i aixecar-se d'una cadira sense ajuda. | Entrenament multicomponent d'intensitat moderada, segons tolerància. |
| 4. Alt | Compleix els criteris del nivell moderat, practica exercici regularment i presenta bona tolerància a l'esforç. | Manteniment i millora progressiva de les capacitats físiques. |

En cas de criteris contradictoris, prioritzaria la capacitat funcional sobre la freqüència d'activitat física.

### 2. Priorització de les capacitats físiques

| Capacitat | Criteris per prioritzar-la |
| --- | --- |
| Resistència | Sedentarisme, fatiga habitual amb l'activitat o dificultat per caminar deu minuts seguits. |
| Força | Dificultat per aixecar-se d'una cadira, pujar escales o realitzar tasques quotidianes que requereixen força. |
| Equilibri | Inestabilitat, por de caure, antecedents de caigudes o necessitat de suport. |
| Flexibilitat i mobilitat | Rigidesa articular o limitació de l'amplitud dels moviments. |

Les prioritats no són excloents: una persona pot necessitar potenciar diverses capacitats simultàniament.

### 3. Influència dels factors individuals

- Activitat habitual: determina principalment el volum inicial, la intensitat i el ritme de progressió.
- Mobilitat: determina els moviments, les posicions d'execució i la dificultat dels exercicis.
- Edat: és un factor contextual, però no hauria de determinar directament el nivell funcional.

Una persona sedentària amb bona autonomia pot pertànyer al nivell moderat funcional, però necessitar una càrrega inicial baixa.

Recomanació per al SBC: separar el nivell funcional, el nivell d'activitat habitual i les capacitats que cal potenciar. Tots els perfils haurien de tendir cap a un programa multicomponent, modificant el pes de cada modalitat segons les necessitats individuals. CNIB+1


La classificació proposada és qualitativa i operativa, no una escala clínica validada.

Ara que ja tenim una idea de com classificar els usuaris, voldríem centrar-nos en la construcció del programa d'exercicis.


## Pregunta 5:


Com organitzaries un programa setmanal de 3 a 7 dies per a una persona gran, tenint en compte el seu nivell funcional, les capacitats que necessita potenciar i el temps disponible?

Ens interessa especialment:

1. Com distribuiries les activitats de resistència, força, equilibri i flexibilitat al llarg de la setmana.
2. Com decidiries la durada de l'escalfament, la part principal i la tornada a la calma en sessions de 30 a 90 minuts.
3. Quins criteris seguiries per alternar sessions, evitar esforços repetitius i afavorir la recuperació.
4. Com adaptaries aquesta distribució a persones amb nivells funcionals diferents.

Ens agradaria obtenir criteris pràctics i orientatius, no un programa complet per a una persona concreta.

Respon en un màxim de 300 paraules, preferiblement amb regles generals o una taula. Evita repetir les explicacions sobre l'avaluació inicial i la seguretat.

## Resposta 5. Organització del programa setmanal


### 1. Distribució de les capacitats físiques

| Capacitat | Freqüència orientativa | Distribució |
| --- | --- | --- |
| Resistència | 3-7 dies/setmana | Repartir el volum setmanal en diverses sessions. |
| Força | 2-3 dies/setmana | Evitar treballar intensament els mateixos grups musculars en dies consecutius. |
| Equilibri | 3-7 dies/setmana | Incorporar blocs curts en diferents sessions. |
| Flexibilitat i mobilitat | 2-7 dies/setmana | Integrar-les principalment en l'escalfament i la tornada a la calma, segons el tipus d'exercici. |

Com a objectiu general, l'OMS recomana acumular entre 150 i 300 minuts setmanals d'activitat aeròbica moderada, assolits progressivament segons la capacitat individual.

### 2. Distribució temporal de les sessions

| Durada | Escalfament | Part principal | Tornada a la calma |
| --- | --- | --- | --- |
| 30 min | 5 | 20 | 5 |
| 45 min | 10 | 30 | 5 |
| 60 min | 10 | 40 | 10 |
| 75 min | 10 | 55 | 10 |
| 90 min | 15 | 60 | 15 |

Aquests repartiments són orientatius. Les pauses es comptabilitzen dins del temps de la sessió.

### 3. Regles de distribució i recuperació

- Deixar aproximadament 48 hores entre sessions exigents dels mateixos grups musculars.
- Alternar sessions exigents amb sessions lleugeres.
- Combinar diverses capacitats en una mateixa sessió, especialment si només hi ha tres dies disponibles.
- Prioritzar les capacitats deficitàries sense excloure les altres.
- Realitzar els exercicis d'equilibri abans d'acumular fatiga significativa.
- Incorporar dies de recuperació activa en programes de sis o set dies.

### 4. Adaptació segons el nivell funcional

| Nivell | Intensitat inicial | Distribució prioritària |
| --- | --- | --- |
| Molt baix | Molt lleugera | Mobilitat, força funcional i descansos freqüents. |
| Baix | Lleugera | Força bàsica, equilibri i resistència progressiva. |
| Moderat | Lleugera-moderada | Treball multicomponent equilibrat. |
| Alt | Moderada | Major volum, varietat i progressió. |

La disponibilitat determina la distribució temporal, però la capacitat funcional determina la càrrega. Disposar de més dies o minuts no implica necessàriament haver de fer més exercici.

Gràcies, amb això ja tenim una idea de com distribuir les sessions durant la setmana.

Per acabar l'entrevista, voldríem centrar-nos en la selecció dels exercicis concrets que formaran cada sessió.


## Pregunta 6:


Quins criteris seguiries per seleccionar i ordenar els exercicis dins d'una sessió, un cop coneixes el nivell funcional, les capacitats prioritàries, les limitacions i el temps disponible de la persona?

Ens interessa especialment:

1. Quines característiques hauríem de conèixer de cada exercici per decidir si és adequat per a una persona.
2. Com determinaries si un exercici és incompatible amb una malaltia o limitació funcional.
3. Com escolliries entre diversos exercicis compatibles per treballar una mateixa capacitat.
4. Quines regles d'ordre seguiries per garantir una progressió coherent de l'esforç durant la sessió.

Ens agradaria obtenir criteris que es puguin representar mitjançant atributs i regles senzilles, evitant una complexitat excessiva.

Respon en un màxim de 300 paraules, prioritzant criteris concrets i sense repetir les recomanacions generals de les preguntes anteriors.

## Resposta 6. Selecció i ordenació dels exercicis


### 1. Característiques de cada exercici

Representaria cada exercici mitjançant els atributs següents:

| Atribut | Possibles valors |
| --- | --- |
| Capacitat treballada | Resistència, força, equilibri, flexibilitat. |
| Fase compatible | Escalfament, part principal, tornada a la calma. |
| Dificultat funcional | Molt baixa, baixa, moderada, alta. |
| Intensitat | Lleugera, moderada, elevada. |
| Grups musculars | Extremitats superiors, inferiors, tronc. |
| Posició | Assegut, dret, estirat. |
| Impacte | Nul, baix, alt. |
| Requisits funcionals | Mobilitat, estabilitat, coordinació, força. |
| Material i suport | Cadira, peses, bandes elàstiques, cap. |
| Contraindicacions i precaucions | Malalties, limitacions i circumstàncies específiques. |
| Dosificació | Durada, repeticions, sèries i descansos. |

### 2. Criteris d'incompatibilitat

| Condició de la persona | Restricció orientativa |
| --- | --- |
| Equilibri deficient | Excloure exercicis inestables sense suport. |
| Artrosi simptomàtica de genoll | Evitar impactes i moviments que provoquin dolor. |
| Osteoporosi | Evitar flexions vertebrals pronunciades amb càrrega. |
| Mobilitat articular reduïda | Excloure moviments que superin el rang disponible. |
| Hipertensió | Evitar esforços màxims i exercicis que impliquin contenir la respiració. |

Les incompatibilitats depenen de la manifestació individual de la malaltia, no únicament del diagnòstic.

### 3. Selecció entre exercicis compatibles

Aplicaria els criteris següents, per ordre de prioritat:

1. Respectar totes les restriccions individuals.
2. Treballar les capacitats prioritàries.
3. Ajustar-se al nivell funcional.
4. Evitar sobrecarregar grups musculars.
5. Ajustar-se al temps i material disponibles.
6. Afavorir la varietat i les preferències personals.

### 4. Ordenació dins de la sessió

| Ordre | Activitat |
| --- | --- |
| 1 | Mobilitat articular i activació progressiva. |
| 2 | Equilibri i coordinació, abans d'acumular fatiga. |
| 3 | Treball de les capacitats prioritàries. |
| 4 | Exercicis complementaris. |
| 5 | Reducció progressiva de la intensitat. |
| 6 | Estiraments suaus i relaxació. |

Dins del treball de força, prioritzaria els exercicis multiarticulars abans dels específics.

La compatibilitat ha de ser un requisit obligatori; la prioritat, la varietat i les preferències han de ser criteris de selecció. L'ordre proposat és orientatiu, no una seqüència clínica universal.
