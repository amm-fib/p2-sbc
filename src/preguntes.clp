(defmodule PREGUNTES (import MAIN ?ALL))


;;; SUBPROBLEMA 1: OBTENIR LES DADES
;;;
;;; Fa el questionari i omple la instancia [persona] de l'ontologia.
;;;
;;; Cada pregunta es una regla. Una regla nomes s'activa quan ja s'ha
;;; fet la pregunta anterior (fet pregunta-feta), de manera que l'ordre
;;; del questionari el fixa la cadena de regles, no la saliencia.
;;; Hi ha dues preguntes condicionals:
;;;   - l'estat de control, nomes si la persona te alguna malaltia
;;;   - el detall dels simptomes, nomes si diu que n'ha tingut algun
;;;
;;; Ordre: edat, activitat, malalties, control, simptomes, mobilitat,
;;; autonomies, caigudes, equilibri, dies i temps
;;; [Expert LLM 2: contingut i ordre del questionari inicial]
;;;
;;; "No ho se" es guarda com a "desconegut", que no es el mateix que
;;; "no" (A4). [Expert LLM 2]


;;; FETS DE CONTROL DEL MODUL

;;; Una pregunta que ja s'ha fet. El valor es el nom del slot de
;;; Persona o el codi del simptoma
(deftemplate PREGUNTES::pregunta-feta
   (slot pregunta (type SYMBOL))
)

;;; Una malaltia de l'ontologia per la qual ja s'ha preguntat
(deftemplate PREGUNTES::malaltia-preguntada
   (slot malaltia (type INSTANCE-NAME))
)

;;; Resposta a la pregunta general de simptomes d'alarma
(deftemplate PREGUNTES::resposta-alarma
   (slot valor (type SYMBOL) (allowed-symbols si no))
)

;;; Simptoma d'alarma que es pot preguntar: el codi de l'ontologia
;;; (Persona.sintomesAlarma), l'ordre i el text de la pregunta
(deftemplate PREGUNTES::sintoma
   (slot codi (type SYMBOL))
   (slot ordre (type INTEGER))
   (slot text (type STRING))
)


;;; Simptomes que obliguen a no fer exercici i anar al metge (S1)
;;; [Font: EFS, p. 48-50] dolor al pit, mareig o sincope, dispnea en
;;;   repos i infeccio aguda o febre
;;; [Sentit comu] lesio o operacio recent
(deffacts PREGUNTES::sintomes-alarma
   (sintoma (codi dolor-toracic) (ordre 1)
      (text "Dolor o pressio al pit"))
   (sintoma (codi desmai) (ordre 2)
      (text "Marejos forts o perdua de coneixement"))
   (sintoma (codi dispnea-repos) (ordre 3)
      (text "Falta d'aire en repos o amb esforcos molt petits"))
   (sintoma (codi malaltia-aguda) (ordre 4)
      (text "Una malaltia aguda ara mateix (febre, grip, infeccio)"))
   (sintoma (codi lesio-recent) (ordre 5)
      (text "Una lesio, fractura o operacio recent"))
)


;;; FUNCIONS DE LECTURA
;;; Nomes llegeixen i validen la resposta. No decideixen res.

;;; Llegeix un enter dins d'un interval
(deffunction PREGUNTES::llegir-enter (?min ?max)
   (bind ?valor (read))
   (while (or (not (integerp ?valor))
              (< ?valor ?min)
              (> ?valor ?max)) do
      (printout t "Valor invalid. Introdueix un enter entre "
                  ?min " i " ?max ": ")
      (bind ?valor (read)))
   (return ?valor)
)

;;; Llegeix una resposta si/no
(deffunction PREGUNTES::llegir-si-no ()
   (bind ?valor (read))
   (while (and (neq ?valor si) (neq ?valor no)) do
      (printout t "Resposta invalida. Introdueix si o no: ")
      (bind ?valor (read)))
   (return ?valor)
)

;;; Mostra una pregunta amb opcions numerades i retorna el valor triat.
;;; ?valors son els simbols de l'ontologia, en el mateix ordre que
;;; els ?textos que veu la persona
(deffunction PREGUNTES::preguntar-opcio (?pregunta ?valors $?textos)
   (printout t crlf ?pregunta crlf)
   (loop-for-count (?i 1 (length$ ?textos)) do
      (printout t "   " ?i ". " (nth$ ?i ?textos) crlf))
   (printout t "Opcio: ")
   (return (nth$ (llegir-enter 1 (length$ ?valors)) ?valors))
)

;;; Mostra una pregunta de si/no i retorna la resposta
(deffunction PREGUNTES::preguntar-si-no (?pregunta)
   (printout t crlf ?pregunta " (si/no): ")
   (return (llegir-si-no))
)


;;; INICI

;;; Crea la persona buida. Les regles seguents n'omplen els slots
(defrule PREGUNTES::crear-persona
   (not (object (is-a Persona)))
   =>
   (printout t crlf "===== QUESTIONARI =====" crlf)
   (make-instance persona of Persona)
)


;;; DADES PERSONALS

;;; [Enunciat] el sistema es per a persones de 65 anys o mes
(defrule PREGUNTES::preguntar-edat
   (object (is-a Persona) (name ?p))
   (not (pregunta-feta (pregunta edat)))
   =>
   (printout t crlf "Quina edat tens? (65-120): ")
   (send ?p put-edat (llegir-enter 65 120))
   (assert (pregunta-feta (pregunta edat)))
)

;;; Decideix l'etapa del programa (A5) [Enunciat]
(defrule PREGUNTES::preguntar-activitat
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta edat))
   (not (pregunta-feta (pregunta activitatHabitual)))
   =>
   (send ?p put-activitatHabitual
      (preguntar-opcio "Amb quina frequencia fas activitat fisica?"
         (create$ sedentari ocasional habitual)
         "Gairebe mai (sedentari)"
         "1 o 2 dies a la setmana"
         "3 dies o mes a la setmana"))
   (assert (pregunta-feta (pregunta activitatHabitual)))
)


;;; SALUT

;;; Pregunta per cada malaltia de l'ontologia, en ordre alfabetic.
;;; Si s'afegeix una malaltia a l'ontologia, es pregunta sola.
;;; Nomes s'activa per a la malaltia no preguntada amb el nom mes petit
(defrule PREGUNTES::preguntar-malaltia
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta activitatHabitual))
   (object (is-a Malaltia) (name ?m) (nom ?nom))
   (not (malaltia-preguntada (malaltia ?m)))
   (not (and (object (is-a Malaltia) (name ?m2)
                (nom ?nom2&:(< (str-compare ?nom2 ?nom) 0)))
             (not (malaltia-preguntada (malaltia ?m2)))))
   =>
   (if (eq (preguntar-si-no
              (str-cat "Tens diagnosticada aquesta malaltia: " ?nom "?"))
           si)
      then
      (slot-insert$ ?p malalties
         (+ 1 (length$ (send ?p get-malalties))) ?m))
   (assert (malaltia-preguntada (malaltia ?m)))
)

;;; Quan ja s'ha preguntat per totes les malalties
(defrule PREGUNTES::malalties-preguntades
   (pregunta-feta (pregunta activitatHabitual))
   (not (pregunta-feta (pregunta malalties)))
   (not (and (object (is-a Malaltia) (name ?m))
             (not (malaltia-preguntada (malaltia ?m)))))
   =>
   (assert (pregunta-feta (pregunta malalties)))
)

;;; Pregunta condicional: nomes si te alguna malaltia.
;;; Una malaltia no controlada obliga a una valoracio professional (S2).
;;; No es pot suposar que esta controlada si no se sap [Expert LLM 2]
(defrule PREGUNTES::preguntar-control-malalties
   (object (is-a Persona) (name ?p) (malalties ? $?))
   (pregunta-feta (pregunta malalties))
   (not (pregunta-feta (pregunta estatMalalties)))
   =>
   (send ?p put-estatMalalties
      (preguntar-opcio
         "Tens les malalties controlades (tractament estable i cap empitjorament recent)?"
         (create$ controlades no-controlades desconegut)
         "Si, totes"
         "No, alguna no esta controlada"
         "No ho se"))
   (assert (pregunta-feta (pregunta estatMalalties)))
)

;;; Si no te cap malaltia, no cal preguntar pel control
(defrule PREGUNTES::sense-malalties
   (object (is-a Persona) (name ?p) (malalties))
   (pregunta-feta (pregunta malalties))
   (not (pregunta-feta (pregunta estatMalalties)))
   =>
   (send ?p put-estatMalalties sense-malalties)
   (assert (pregunta-feta (pregunta estatMalalties)))
)

;;; Pregunta general de simptomes d'alarma (S1). Si diu que si,
;;; es pregunta per cada simptoma. Idea del questionari PAR-Q
;;; [Expert LLM 1] [Font: Guia Riesgo Cardiovascular, p. 62]
(defrule PREGUNTES::preguntar-alarma
   (pregunta-feta (pregunta estatMalalties))
   (not (resposta-alarma))
   =>
   (printout t crlf
      "Ultimament has tingut algun d'aquests simptomes?" crlf
      "   dolor al pit, marejos forts, falta d'aire en repos," crlf
      "   febre o infeccio, o una lesio o operacio recent" crlf
      "(si/no): ")
   (assert (resposta-alarma (valor (llegir-si-no))))
)

;;; Si no n'ha tingut cap, la llista de simptomes queda buida
(defrule PREGUNTES::sense-alarma
   (resposta-alarma (valor no))
   (not (pregunta-feta (pregunta sintomesAlarma)))
   =>
   (assert (pregunta-feta (pregunta sintomesAlarma)))
)

;;; Pregunta condicional per cada simptoma, en l'ordre de la taula
(defrule PREGUNTES::preguntar-sintoma
   (object (is-a Persona) (name ?p))
   (resposta-alarma (valor si))
   (sintoma (codi ?c) (ordre ?o) (text ?text))
   (not (pregunta-feta (pregunta ?c)))
   (not (and (sintoma (codi ?c2) (ordre ?o2&:(< ?o2 ?o)))
             (not (pregunta-feta (pregunta ?c2)))))
   =>
   (if (eq (preguntar-si-no (str-cat "   " ?text "?")) si)
      then
      (slot-insert$ ?p sintomesAlarma
         (+ 1 (length$ (send ?p get-sintomesAlarma))) ?c))
   (assert (pregunta-feta (pregunta ?c)))
)

;;; Quan ja s'ha preguntat per tots els simptomes
(defrule PREGUNTES::sintomes-preguntats
   (resposta-alarma (valor si))
   (not (pregunta-feta (pregunta sintomesAlarma)))
   (not (and (sintoma (codi ?c))
             (not (pregunta-feta (pregunta ?c)))))
   =>
   (assert (pregunta-feta (pregunta sintomesAlarma)))
)


;;; MOBILITAT I AUTONOMIA

;;; Si necessita suport per caminar, el nivell es baix o molt baix (A2)
;;; [Expert LLM 2]
(defrule PREGUNTES::preguntar-mobilitat
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta sintomesAlarma))
   (not (pregunta-feta (pregunta mobilitat)))
   =>
   (send ?p put-mobilitat
      (preguntar-opcio "Com camines habitualment?"
         (create$ normal limitada amb-suport dependent)
         "Sense cap problema"
         "Amb alguna dificultat, pero sense ajuda"
         "Amb basto o caminador"
         "Necessito l'ajuda d'una altra persona"))
   (assert (pregunta-feta (pregunta mobilitat)))
)

;;; Tres preguntes d'autonomia (A1). El sistema no pot fer proves
;;; fisiques, nomes preguntes que la persona pot respondre sola
;;; [Expert LLM 2]
(defrule PREGUNTES::preguntar-caminar
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta mobilitat))
   (not (pregunta-feta (pregunta caminar)))
   =>
   (if (eq (preguntar-si-no
              "Pots caminar 10 minuts seguits sense aturar-te?")
           si)
      then
      (slot-insert$ ?p activitatsAutonomes
         (+ 1 (length$ (send ?p get-activitatsAutonomes))) caminar))
   (assert (pregunta-feta (pregunta caminar)))
)

(defrule PREGUNTES::preguntar-escales
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta caminar))
   (not (pregunta-feta (pregunta escales)))
   =>
   (if (eq (preguntar-si-no
              "Pots pujar un pis d'escales sense ajuda?")
           si)
      then
      (slot-insert$ ?p activitatsAutonomes
         (+ 1 (length$ (send ?p get-activitatsAutonomes))) escales))
   (assert (pregunta-feta (pregunta escales)))
)

(defrule PREGUNTES::preguntar-cadira
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta escales))
   (not (pregunta-feta (pregunta aixecar-cadira)))
   =>
   (if (eq (preguntar-si-no
              "Pots aixecar-te d'una cadira sense ajuda?")
           si)
      then
      (slot-insert$ ?p activitatsAutonomes
         (+ 1 (length$ (send ?p get-activitatsAutonomes)))
         aixecar-cadira))
   (assert (pregunta-feta (pregunta aixecar-cadira)))
)


;;; CAIGUDES I EQUILIBRI

;;; Les caigudes son un dels riscos principals de la gent gran
;;; [Enunciat]. Categories i "no ho se" [Expert LLM 2].
;;; El periode d'un any es decisio nostra [Sentit comu]
(defrule PREGUNTES::preguntar-caigudes
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta aixecar-cadira))
   (not (pregunta-feta (pregunta caigudes)))
   =>
   (send ?p put-caigudes
      (preguntar-opcio "Has caigut durant l'ultim any?"
         (create$ cap una-lleu una-amb-lesio recurrents desconegut)
         "No"
         "Una vegada, sense fer-me mal"
         "Una vegada, i em vaig fer mal"
         "Dues vegades o mes"
         "No ho se"))
   (assert (pregunta-feta (pregunta caigudes)))
)

;;; Inestabilitat o por de caure: cal prioritzar l'equilibri (N8)
;;; [Expert LLM 2]
(defrule PREGUNTES::preguntar-equilibri
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta caigudes))
   (not (pregunta-feta (pregunta problemesEquilibri)))
   =>
   (send ?p put-problemesEquilibri
      (preguntar-opcio
         "Et sents inestable o tens por de caure quan camines o et gires?"
         (create$ si no desconegut)
         "Si"
         "No"
         "No ho se"))
   (assert (pregunta-feta (pregunta problemesEquilibri)))
)


;;; DISPONIBILITAT

;;; [Enunciat] de 3 a 7 sessions a la setmana
(defrule PREGUNTES::preguntar-dies
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta problemesEquilibri))
   (not (pregunta-feta (pregunta diesDisponibles)))
   =>
   (printout t crlf
      "Quants dies a la setmana pots fer exercici? (3-7): ")
   (send ?p put-diesDisponibles (llegir-enter 3 7))
   (assert (pregunta-feta (pregunta diesDisponibles)))
)

;;; [Enunciat] sessions de 30 minuts a 1 hora i mitja
(defrule PREGUNTES::preguntar-temps
   (object (is-a Persona) (name ?p))
   (pregunta-feta (pregunta diesDisponibles))
   (not (pregunta-feta (pregunta tempsDisponible)))
   =>
   (printout t crlf
      "De quant temps disposes per sessio? (30-90 minuts): ")
   (send ?p put-tempsDisponible (llegir-enter 30 90))
   (assert (pregunta-feta (pregunta tempsDisponible)))
)


;;; FINAL

(defrule PREGUNTES::fi-questionari
   (pregunta-feta (pregunta tempsDisponible))
   =>
   (printout t crlf "Dades registrades correctament!" crlf)
)
