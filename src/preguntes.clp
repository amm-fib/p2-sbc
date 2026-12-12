(defmodule PREGUNTES (import MAIN ?ALL))


;;; Cada pregunta es una regla. Una pregunta nomes es fa quan ja s'ha
;;; fet l'anterior (fet pregunta-feta).
;;; Ordre: edat, activitat, malalties, control, simptomes, mobilitat,
;;; autonomia, caigudes, equilibri, dies i temps
;;; "No ho se" es guarda com a desconegut (A4)


;;; Fets de control

;;; Pregunta que ja s'ha fet (nom del slot de Persona o codi del simptoma)
(deftemplate PREGUNTES::pregunta-feta
   (slot pregunta (type SYMBOL))
)

;;; Malaltia per la qual ja s'ha preguntat
(deftemplate PREGUNTES::malaltia-preguntada
   (slot malaltia (type INSTANCE-NAME))
)

;;; Resposta a la pregunta general de simptomes
(deftemplate PREGUNTES::resposta-alarma
   (slot valor (type SYMBOL) (allowed-symbols si no))
)

;;; Els simptomes d'alarma son a coneixement.clp


;;; Funcions de lectura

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

;;; Mostra una pregunta amb opcions numerades i retorna el valor triat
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


;;; Crea la persona buida
(defrule PREGUNTES::crear-persona
   (not (object (is-a Persona)))
   =>
   (printout t crlf "===== QUESTIONARI =====" crlf)
   (make-instance persona of Persona)
)


;;; Dades personals

;;; Edat
(defrule PREGUNTES::preguntar-edat
   (object (is-a Persona) (name ?p))
   (not (pregunta-feta (pregunta edat)))
   =>
   (printout t crlf "Quina edat tens? (65-120): ")
   (send ?p put-edat (llegir-enter 65 120))
   (assert (pregunta-feta (pregunta edat)))
)

;;; Activitat habitual (A5)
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


;;; Salut

;;; Una pregunta per cada malaltia de l'ontologia, per ordre alfabetic.
;;; Nomes es pregunta la primera que encara no s'ha preguntat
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
              (str-cat "Problema de salut diagnosticat: " ?nom "?"))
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

;;; Control de les malalties, nomes si en te alguna (S2)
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

;;; Sense malalties no cal preguntar pel control
(defrule PREGUNTES::sense-malalties
   (object (is-a Persona) (name ?p) (malalties))
   (pregunta-feta (pregunta malalties))
   (not (pregunta-feta (pregunta estatMalalties)))
   =>
   (send ?p put-estatMalalties sense-malalties)
   (assert (pregunta-feta (pregunta estatMalalties)))
)

;;; Pregunta general de simptomes d'alarma (S1)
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

;;; Si no n'ha tingut cap
(defrule PREGUNTES::sense-alarma
   (resposta-alarma (valor no))
   (not (pregunta-feta (pregunta sintomesAlarma)))
   =>
   (assert (pregunta-feta (pregunta sintomesAlarma)))
)

;;; Si n'ha tingut algun, es pregunta per cada simptoma en ordre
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


;;; Mobilitat i autonomia

;;; Mobilitat (A2)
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

;;; Preguntes d'autonomia (A1)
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


;;; Caigudes i equilibri

;;; Caigudes de l'ultim any (A6). El periode d'un any es sentit comu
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

;;; Inestabilitat o por de caure (N8)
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


;;; Disponibilitat

;;; Dies a la setmana (3-7)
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

;;; Minuts per sessio (30-90)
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


;;; Final del questionari
(defrule PREGUNTES::fi-questionari
   (pregunta-feta (pregunta tempsDisponible))
   =>
   (printout t crlf "Dades registrades correctament!" crlf)
)
