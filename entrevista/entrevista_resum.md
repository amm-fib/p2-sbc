# Resum de l'entrevista amb un LLM

## 1. Objectiu de l'entrevista

L'objectiu de l'entrevista ha sigut extreure coneixement expert sobre la prescripció d'exercici físic per a persones de 65 anys o més, per poder orientar després el disseny del nostre sistema. Hem posat especial èmfasi en l'avaluació inicial de la persona, la identificació de riscos, la classificació funcional, la planificació setmanal i la selecció d'exercicis.

La informació recollida constitueix una proposta de coneixement del domini. Abans de convertir les recomanacions en regles definitives les haurem de
contrastar amb el material especialitzat que ens ha proporcionat l'assignatura i delimitar l'abast real del sistema.

## 2. Metodologia

Hem demanat a un model de llenguatge que adoptés el paper d'un professional especialitzat en exercici físic per a persones grans, geriatria i prevenció de riscos. La conversa l'hem estructurat en sis preguntes consecutives, orientades a passar del plantejament general del problema a criteris concrets de selecció i organització d'exercicis.

| Pregunta | Tema | Finalitat |
| --- | --- | --- |
| P1 | Procés d'avaluació i disseny | Identificar les fases de treball i les dades rellevants de la persona. |
| P2 | Qüestionari inicial | Proposar un conjunt reduït de preguntes que la persona pugui respondre. |
| P3 | Criteris de seguretat | Aclarir quan generar, adaptar o no generar un programa automàtic. |
| P4 | Classificació funcional | Definir nivells funcionals i prioritats d'entrenament. |
| P5 | Planificació setmanal | Obtenir criteris de freqüència, durada, distribució i recuperació. |
| P6 | Selecció i ordenació | Determinar els atributs dels exercicis i les regles de compatibilitat. |

La tercera pregunta va sorgir de la necessitat de matisar algunes condicions de bloqueig proposades a la segona resposta. Posteriorment vam demanar respostes més breus i centrades en criteris aplicables al sistema. La transcripció es conserva separadament a `entrevista_completa.md`.

## 3. Coneixement extret

### 3.1. Avaluació inicial de la persona (P1–P2)

L'edat cronològica és una dada de context, però no hauria de determinar per si sola la intensitat del programa. La capacitat funcional, el nivell d'activitat habitual, les limitacions i l'estat de salut permeten obtenir una descripció més útil de la persona.

El model proposa un qüestionari inicial d'unes dotze preguntes, amb possibles preguntes condicionals quan es detectin factors de risc. Les dimensions principals són:

| Dimensió | Informació proposada | Utilitat per al sistema |
| --- | --- | --- |
| Dades bàsiques | Edat | Contextualitzar el perfil. |
| Activitat habitual | Freqüència d'activitat física | Orientar la càrrega inicial i la progressió. |
| Salut | Malalties, estat de control, símptomes i restriccions | Identificar precaucions i possibles bloquejos. |
| Medicació | Tractaments que poden influir en l'exercici | Detectar riscos que requereixen precaucions o valoració. |
| Mobilitat | Dificultats per caminar i necessitat de suport | Seleccionar posicions i exercicis compatibles. |
| Autonomia | Capacitat de caminar, pujar escales o aixecar-se d'una cadira | Estimar les capacitats funcionals sense proves clíniques. |
| Equilibri | Inestabilitat i antecedents de caigudes | Identificar adaptacions i necessitats de supervisió. |
| Objectius | Capacitats que la persona vol millorar | Orientar les prioritats del programa. |
| Disponibilitat | Dies i temps disponible | Establir els límits de la planificació. |

Les preguntes sobre activitats quotidianes s'han de respondre segons l'experiència habitual, sense exigir proves físiques en aquell moment. Com a simplificació inicial, el model considera prescindibles les dades antropomètriques, les proves funcionals supervisades i l'historial clínic detallat. També proposa no confondre una resposta desconeguda amb l'absència d'una malaltia o un risc.

### 3.2. Seguretat i contraindicacions (P2–P3)

L'entrevista distingeix entre la presència d'un factor de risc i una contraindicació per a la pràctica d'exercici. Una malaltia estable pot requerir adaptacions, però no necessàriament excloure tota activitat. El sistema, però, només hauria de generar recomanacions automàtiques quan disposi d'informació suficient per aplicar les restriccions pertinents.

Es proposen tres resultats operatius:

| Resultat | Criteri general | Acció proposada |
| --- | --- | --- |
| `normal` | Sense limitacions o riscos significatius identificats | Generar un programa ajustat al nivell de la persona. |
| `adaptat` | Limitacions o riscos coneguts i gestionables | Generar un programa amb adaptacions i exclusions específiques. |
| `valoracio-professional` | Risc significatiu, estat clínic inestable o informació crítica insuficient | No generar automàticament el programa i recomanar una valoració professional. |

Entre les situacions que el model proposa com a motius de bloqueig hi ha el dolor toràcic recent no estudiat, els desmais inexplicats, la dificultat respiratòria anormal, les malalties descompensades, les lesions recents sense recuperació o les prohibicions mèdiques explícites. Davant de símptomes aguts potencialment greus, la recomanació és buscar atenció sanitària urgent.

En canvi, l'edat avançada, el sedentarisme, una malaltia estable o l'ús habitual d'un bastó no són, per si sols, motius de bloqueig. En casos d'inestabilitat important, caigudes recurrents o restriccions mèdiques poc clares, el model proposa una valoració professional prèvia. Aquests criteris són conservadors i específics de la proposta d'entrevista: **no constitueixen un protocol clínic validat**.

La resposta també suggereix preguntar només pels detalls necessaris quan apareix una malaltia, una caiguda o una limitació: per exemple, l'estat de control, les conseqüències de la caiguda o els moviments explícitament restringits.

### 3.3. Classificació funcional i prioritats (P4)

El model proposa quatre nivells funcionals qualitatius, diferenciats del nivell d'activitat habitual i de la intensitat recomanada:

| Nivell | Característiques orientatives | Orientació del programa |
| --- | --- | --- |
| `molt-baix` | Mobilitat molt limitada i autonomia reduïda | Mobilitat, força funcional i exercicis asseguts. |
| `baix` | Autonomia conservada amb dificultats en activitats quotidianes | Força bàsica, equilibri i resistència lleugera. |
| `moderat` | Autonomia per caminar, pujar escales i aixecar-se d'una cadira | Treball multicomponent, segons la tolerància. |
| `alt` | Bona autonomia, exercici habitual i tolerància a l'esforç | Manteniment, varietat i progressió. |

Quan els indicadors es contradiguin, el model recomana donar més pes a la capacitat funcional que a la freqüència d'exercici. Una persona sedentària pot conservar un nivell funcional moderat i, malgrat això, necessitar una càrrega inicial baixa.

Les capacitats a prioritzar es poden identificar a partir de les dificultats descrites:

| Capacitat | Indicadors principals |
| --- | --- |
| Resistència | Sedentarisme, fatiga habitual o dificultat per caminar deu minuts. |
| Força | Dificultat per aixecar-se d'una cadira, pujar escales o fer tasques de força. |
| Equilibri | Inestabilitat, por de caure, caigudes o necessitat de suport. |
| Flexibilitat i mobilitat | Rigidesa articular o limitació del moviment. |

Les prioritats no són excloents: el programa hauria de tendir a ser multicomponent. 

### 3.4. Planificació del programa setmanal (P1 i P5)

La disponibilitat de dies i minuts permet organitzar el programa, però no determina per si sola la càrrega física adequada. El model proposa distribuir diverses capacitats al llarg de la setmana, combinar-les si només hi ha pocs dies disponibles i reservar activitats suaus o de recuperació activa quan la freqüència és elevada.

| Capacitat | Freqüència orientativa proposada |
| --- | --- |
| Resistència | 3–7 dies per setmana. |
| Força | 2–3 dies per setmana. |
| Equilibri | 3–7 dies per setmana. |
| Flexibilitat i mobilitat | 2–7 dies per setmana. |

Com a criteris de recuperació, proposa evitar sessions exigents dels mateixos grups musculars en dies consecutius, deixar aproximadament 48 hores entre esforços importants equivalents i alternar dies intensos amb dies lleugers.

Cada sessió ha de seguir l'estructura `escalfament → part principal → tornada a la calma`. La distribució temporal suggerida és orientativa:

| Durada total | Escalfament | Part principal | Tornada a la calma |
| --- | --- | --- | --- |
| 30 min | 5 min | 20 min | 5 min |
| 45 min | 10 min | 30 min | 5 min |
| 60 min | 10 min | 40 min | 10 min |
| 75 min | 10 min | 55 min | 10 min |
| 90 min | 15 min | 60 min | 15 min |

Les pauses poden formar part del temps total. El model adverteix que una persona pot disposar de 30 minuts i no tolerar inicialment aquesta durada d'activitat; en aquest cas no s'hauria de prioritzar el compliment formal de la durada per sobre de la seguretat.

### 3.5. Selecció i ordenació dels exercicis (P6)

Per seleccionar exercicis adequats, l'entrevista proposa representar-ne la capacitat treballada, les fases compatibles, la dificultat funcional, la intensitat, els grups musculars, la posició, l'impacte, els requisits funcionals, el material, els riscos i la dosificació.

Els criteris de selecció apareixen jerarquitzats:

1. Respectar les restriccions individuals i excloure exercicis incompatibles.
2. Prioritzar les capacitats que cal potenciar.
3. Ajustar la dificultat al nivell funcional.
4. Evitar la sobrecàrrega dels mateixos grups musculars.
5. Respectar el temps i els recursos disponibles.
6. Afavorir la varietat i les preferències quan existeixin alternatives compatibles.

Com a seqüència orientativa dins de la sessió, es proposa començar amb mobilitat i activació progressiva; situar el treball d'equilibri abans d'una fatiga important; continuar amb les capacitats prioritàries i activitats complementàries; i acabar reduint l'esforç amb moviments suaus i estiraments adequats.

La conclusió central d'aquesta resposta és que **la compatibilitat és una condició obligatòria**, mentre que les prioritats, la varietat i les preferències són criteris per escollir entre alternatives segures.

## 4. Implicacions proposades per al sistema expert

Aquesta secció recull possibles conseqüències del coneixement extret. **No pressuposa que les modificacions ja s'hagin implementat ni que totes s'hagin d'incorporar.**

| Element del sistema | Implicació a valorar | Preguntes d'origen |
| --- | --- | --- |
| Ontologia `Persona` | Afegir informació sobre mobilitat, autonomia, caigudes, símptomes i estat de les malalties. | P1–P3 |
| Ontologia `Exercici` | Representar posició, impacte, requisits funcionals, intensitat i, si escau, grups musculars. | P6 |
| `PREGUNTES` | Ampliar el qüestionari i incorporar preguntes condicionals segons els riscos detectats. | P2–P3 |
| `ABSTRACCIO` | Distingir activitat habitual, nivell funcional, limitacions i necessitats físiques. | P1, P4 |
| `CLASSIFICACIO` | Separar l'estat de seguretat, la intensitat inicial i les capacitats prioritàries. | P3–P4 |
| `REFINAMENT` | Filtrar incompatibilitats, prioritzar exercicis i construir sessions amb distribució setmanal i recuperació. | P5–P6 |
| `SORTIDA` | Presentar les sessions i comunicar quan no es pot generar un programa automàtic. | P2–P3, P5 |


## 6. Conclusions

L'entrevista ha permès identificar els elements principals del domini i ordenar el procés de recomanació: recollir informació de la persona, valorar la seguretat, determinar el perfil funcional, prioritzar capacitats i construir un programa setmanal coherent.

El coneixement extret reforça la necessitat de separar la capacitat funcional de l'activitat habitual, tractar les restriccions com a condicions de compatibilitat i reservar els criteris de prioritat per seleccionar entre exercicis admissibles. També ofereix una base per justificar la modularització del sistema i planificar-ne l'ampliació de manera incremental.

Aquest resum és una **síntesi de les respostes del LLM**, no una validació clínica ni una descripció de funcionalitats ja implementades. La fase següent consisteix a contrastar les recomanacions, seleccionar-ne les aplicables i formalitzar-les en l'ontologia i les regles del SBC.
