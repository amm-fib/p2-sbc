(defmodule SORTIDA (import MAIN ?ALL))


;;; Les regles s'executen per capes amb la saliencia, en l'ordre en
;;; que surten a la pantalla
;;;   100  dades                  90  perfil
;;;    80  seguretat              70  bloqueig (R1)
;;;    60  intensitat (N5)        55  capacitats
;;;    50  durada i avisos        45  exercicis descartats
;;;    40  programa no generat    30  sessions
;;;    10  recordatori (R2)


;;; Funcions per escriure

;;; Nom del dia de la setmana
(deffunction SORTIDA::nom-dia (?d)
   (nth$ ?d (create$ Dilluns Dimarts Dimecres Dijous Divendres
                     Dissabte Diumenge))
)

;;; Nom del tipus de sessio
(deffunction SORTIDA::nom-tipus-sessio (?t)
   (switch ?t
      (case A then "aerobica (resistencia)")
      (case B then "forca i equilibri")
      (case C then "mixta (resistencia, forca i equilibri)")
      (case D then "suau, de recuperacio activa")
      (default ""))
)

;;; Nom de la part de la sessio
(deffunction SORTIDA::nom-part (?t)
   (switch ?t
      (case escalfament then "Escalfament")
      (case principal then "Part principal")
      (case tornada then "Tornada a la calma")
      (default ?t))
)

;;; Llista separada per comes, o "cap" si es buida
(deffunction SORTIDA::llista ($?valors)
   (if (= (length$ ?valors) 0) then (return "cap"))
   (bind ?text (str-cat (nth$ 1 ?valors)))
   (loop-for-count (?i 2 (length$ ?valors)) do
      (bind ?text (str-cat ?text ", " (nth$ ?i ?valors))))
   (return ?text)
)

;;; Escriure una part amb els seus exercicis i les pauses
(deffunction SORTIDA::imprimir-part (?part)
   (bind ?minuts (send ?part get-duradaMin))
   (printout t "  " (nom-part (send ?part get-tipus))
               " (" ?minuts " min)" crlf)
   (bind ?suma 0)
   (foreach ?e (send ?part get-exercicis)
      (bind ?min (send ?e get-duradaMin))
      (do-for-fact ((?a assignacio))
         (and (eq ?a:part ?part) (eq ?a:exercici ?e))
         (bind ?min ?a:minuts))
      (bind ?suma (+ ?suma ?min))
      (printout t "    - " (send ?e get-nom) ": " ?min " min, "
                  (send ?e get-capacitat))
      (switch (send ?e get-suport)
         (case cadira then (printout t ", amb una cadira"))
         (case paret then (printout t ", recolzat a la paret"))
         (case persona then (printout t ", amb ajuda d'una persona")))
      (printout t crlf))
   (if (> ?minuts ?suma) then
      (printout t "    - Pauses per descansar: " (- ?minuts ?suma)
                  " min" crlf))
)


;;; Mostrar les dades de la persona
(defrule SORTIDA::mostrar-dades
   (declare (salience 100))
   (object (is-a Persona) (edat ?edat) (activitatHabitual ?act)
      (malalties $?mal) (estatMalalties ?control)
      (sintomesAlarma $?sint) (mobilitat ?mob)
      (activitatsAutonomes $?aut) (caigudes ?caig)
      (problemesEquilibri ?eq) (diesDisponibles ?dies)
      (tempsDisponible ?temps))
   =>
   (bind ?noms (create$))
   (foreach ?m ?mal (bind ?noms (create$ ?noms (send ?m get-nom))))
   (printout t crlf crlf "=============== RESULTAT ===============" crlf
      crlf "DADES" crlf
      "  Edat: " ?edat " anys" crlf
      "  Activitat fisica: " ?act crlf
      "  Malalties: " (llista ?noms) " (estat: " ?control ")" crlf
      "  Simptomes d'alarma: " (llista ?sint) crlf
      "  Mobilitat: " ?mob crlf
      "  Fa sense ajuda: " (llista ?aut) crlf
      "  Caigudes l'ultim any: " ?caig crlf
      "  Inestabilitat: " ?eq crlf
      "  Disponibilitat: " ?dies " dies, " ?temps " minuts per sessio"
      crlf)
)

;;; Mostrar el perfil
(defrule SORTIDA::mostrar-perfil
   (declare (salience 90))
   (perfil (nivell-funcional ?n) (etapa ?et) (grup-edat ?g)
      (fragilitat ?f) (restriccions $?r))
   =>
   (printout t crlf "PERFIL" crlf
      "  Grup d'edat: " ?g crlf
      "  Nivell funcional: " ?n crlf
      "  Etapa del programa: " ?et crlf
      "  Fragilitat: " ?f crlf
      "  Riscos a evitar: " (llista ?r) crlf)
)


;;; Mostrar l'estat de seguretat i els motius
(defrule SORTIDA::mostrar-seguretat
   (declare (salience 80))
   (seguretat (estat ?e))
   =>
   (printout t crlf "SEGURETAT: " ?e crlf)
)

(defrule SORTIDA::mostrar-motiu-seguretat
   (declare (salience 79))
   (motiu (tipus ?t&bloqueig|adaptacio) (codi ?c) (text ?text))
   =>
   (printout t "  [" ?c "] " ?text crlf)
)

;;; No es genera el programa i es recomana anar al metge (R1)
(defrule SORTIDA::mostrar-bloqueig
   (declare (salience 70))
   (seguretat (estat valoracio-professional))
   =>
   (printout t crlf
      "NO ES GENERA CAP PROGRAMA D'EXERCICI." crlf
      "Pels motius anteriors, abans de comencar a fer exercici cal que" crlf
      "et valori un professional sanitari (metge o infermera). Quan" crlf
      "t'hagi valorat, pots tornar a fer el questionari." crlf)
)


;;; Mostrar la intensitat amb l'escala de Borg i el test de parlar (N5)
(defrule SORTIDA::mostrar-intensitat
   (declare (salience 60))
   (intensitat (valor ?v) (dificultat-maxima ?d))
   =>
   (printout t crlf "INTENSITAT: " ?v " (exercicis de dificultat " ?d
               " o menys)" crlf)
   (switch ?v
      (case molt-lleugera then
         (printout t "  Esforc molt suau: menys de 10 a l'escala de Borg (6-20)." crlf))
      (case lleugera then
         (printout t "  Esforc suau: 10 o 11 a l'escala de Borg (6-20)." crlf))
      (case moderada then
         (printout t "  Esforc moderat: 12 o 13 a l'escala de Borg (6-20)." crlf)))
   (printout t "  Has de poder parlar mentre fas l'exercici. Si no pots, baixa el ritme." crlf)
)

;;; Motius de la intensitat
(defrule SORTIDA::mostrar-motius-intensitat
   (declare (salience 59))
   (proposta-intensitat (valor ?v) (motiu ?m))
   =>
   (printout t "  - " ?m " -> " ?v crlf)
)

;;; Mostrar les capacitats prioritaries
(defrule SORTIDA::titol-capacitats
   (declare (salience 56))
   (exists (capacitat-prioritaria))
   (seguretat (estat ~valoracio-professional))
   =>
   (printout t crlf "CAPACITATS PRIORITARIES" crlf)
)

(defrule SORTIDA::mostrar-capacitat
   (declare (salience 55))
   (capacitat-prioritaria (capacitat ?c) (motiu ?m))
   =>
   (printout t "  - " ?c ": " ?m crlf)
)

;;; Mostrar la durada de la sessio i els avisos
(defrule SORTIDA::mostrar-minuts
   (declare (salience 50))
   (minuts-sessio (total ?t) (escalfament ?e) (principal ?p) (tornada ?r))
   =>
   (printout t crlf "DURADA DE CADA SESSIO: " ?t " minuts ("
               ?e " d'escalfament, " ?p " de part principal, "
               ?r " de tornada a la calma)" crlf)
)

(defrule SORTIDA::mostrar-avis
   (declare (salience 49))
   (motiu (tipus avis) (text ?text))
   =>
   (printout t "  Avis: " ?text crlf)
)

;;; Mostrar els exercicis descartats
(defrule SORTIDA::titol-descartats
   (declare (salience 46))
   (exists (descartat))
   =>
   (printout t crlf "EXERCICIS DESCARTATS" crlf)
)

;;; Cada exercici surt un sol cop, amb tots els motius
(deftemplate SORTIDA::descartat-escrit
   (slot exercici (type INSTANCE-NAME))
)

(defrule SORTIDA::mostrar-descartat
   (declare (salience 45))
   (descartat (exercici ?e))
   (not (descartat-escrit (exercici ?e)))
   =>
   (bind ?motius (create$))
   (do-for-all-facts ((?d descartat)) (eq ?d:exercici ?e)
      (bind ?motius (create$ ?motius ?d:motiu)))
   (printout t "  - " (send ?e get-nom) ": " (llista ?motius) crlf)
   (assert (descartat-escrit (exercici ?e)))
)


;;; Informar si no s'ha pogut generar el programa (P8)
(defrule SORTIDA::mostrar-no-generat
   (declare (salience 40))
   (resultat-programa (estat no-generat))
   =>
   (printout t crlf "NO S'HA POGUT GENERAR EL PROGRAMA." crlf)
   (do-for-all-facts ((?m motiu)) (eq ?m:tipus no-generat)
      (printout t "  " ?m:text crlf))
   (printout t "Amb les teves condicions hi ha massa pocs exercicis segurs." crlf
      "Et recomanem que un professional t'ajudi a preparar el programa." crlf)
)

;;; Mostrar el programa
(defrule SORTIDA::titol-programa
   (declare (salience 31))
   (resultat-programa (estat generat) (programa ?pr))
   =>
   (printout t crlf "=========== PROGRAMA SETMANAL ===========" crlf
      (length$ (send ?pr get-sessions)) " sessions. Els dies que no surten"
      " son de descans." crlf)
)

;;; Les sessions s'escriuen per ordre de dia
(deftemplate SORTIDA::sessio-escrita
   (slot sessio (type INSTANCE-NAME))
)

(defrule SORTIDA::mostrar-sessio
   (declare (salience 30))
   (resultat-programa (estat generat) (programa ?pr))
   (object (is-a Programa) (name ?pr) (sessions $? ?s $?))
   (object (is-a Sessio) (name ?s) (dia ?d) (tipusSessio ?t)
      (parts $?parts))
   (not (sessio-escrita (sessio ?s)))
   (not (and (object (is-a Sessio) (name ?s2) (dia ?d2&:(< ?d2 ?d)))
             (not (sessio-escrita (sessio ?s2)))))
   =>
   (printout t crlf (nom-dia ?d) ": sessio " ?t ", " (nom-tipus-sessio ?t)
               crlf)
   (foreach ?part ?parts (imprimir-part ?part))
   (assert (sessio-escrita (sessio ?s)))
)

;;; Recordatori final (R2)
(defrule SORTIDA::recordatori
   (declare (salience 10))
   (resultat-programa (estat generat))
   =>
   (printout t crlf
      "Recorda: aquest programa no substitueix l'opinio del teu metge." crlf
      "Atura't si notes dolor al pit, mareig o falta d'aire, i consulta'l." crlf
      "=========================================" crlf)
)
