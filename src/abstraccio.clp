;;; ============================================================
;;; Modul ABSTRACCIO
;;; Subproblema 2 (classificacio heuristica): ABSTRACCIO DE DADES.
;;;
;;; Passa de les dades concretes de la Persona (edat, activitat
;;; habitual, nivell, malalties, temps) a un PERFIL qualitatiu
;;; (deftemplate perfil, definit a coneixement/coneixement.clp).
;;;
;;; Aquest modul NOMES DESCRIU la persona. No decideix el programa:
;;; aixo es feina de CLASSIFICACIO.
;;;
;;; Cada regla omple un sol slot del perfil i comprova que encara
;;; esta "desconegut", de manera que cada regla es dispara una sola
;;; vegada. Hi ha regles encadenades (fragilitat) que fan servir
;;; el resultat d'altres regles d'abstraccio.
;;;
;;; FONTS: els llindars marcats com a [CRITERI PROPI] encara s'han de
;;; validar amb els documents d'experts o l'entrevista amb l'LLM, i
;;; s'han de justificar a la memoria.
;;; ============================================================

(defmodule ABSTRACCIO (import MAIN ?ALL))


;;; ------------------------------------------------------------
;;; 0. Inicialitzacio
;;; ------------------------------------------------------------

;;; Crea el perfil buit (tots els slots "desconegut") quan ja
;;; existeix la Persona creada pel modul PREGUNTES.
(defrule ABSTRACCIO::crear-perfil
   (object (is-a Persona))
   (not (perfil))
   =>
   (assert (perfil)))


;;; ------------------------------------------------------------
;;; 1. Grup d'edat  (Persona.edat -> perfil.grup-edat)
;;; Classificacio habitual en gerontologia: 65-74, 75-84 i 85+.
;;; [CRITERI PROPI / coneixement general] -> citar font a la memoria.
;;; ------------------------------------------------------------

(defrule ABSTRACCIO::grup-edat-jove-gran
   (object (is-a Persona) (edat ?e&:(< ?e 75)))
   ?p <- (perfil (grup-edat desconegut))
   =>
   (modify ?p (grup-edat jove-gran)))

(defrule ABSTRACCIO::grup-edat-gran
   (object (is-a Persona) (edat ?e&:(>= ?e 75)&:(< ?e 85)))
   ?p <- (perfil (grup-edat desconegut))
   =>
   (modify ?p (grup-edat gran)))

(defrule ABSTRACCIO::grup-edat-molt-gran
   (object (is-a Persona) (edat ?e&:(>= ?e 85)))
   ?p <- (perfil (grup-edat desconegut))
   =>
   (modify ?p (grup-edat molt-gran)))


;;; ------------------------------------------------------------
;;; 2. Forma fisica  (activitatHabitual + nivell -> forma-fisica)
;;; Es combinen la frequencia d'activitat i la condicio fisica que
;;; declara la persona. Davant de respostes contradictories (p.ex.
;;; sedentari pero nivell alt) es tria l'opcio PRUDENT (la mes baixa).
;;;
;;;                 nivell:  baix     mitja    alt
;;;    sedentari             baixa    baixa    mitjana
;;;    ocasional             baixa    mitjana  mitjana
;;;    habitual              mitjana  mitjana  alta
;;;
;;; [CRITERI PROPI] -> validar amb Ay. Madrid cap. 4 i l'LLM.
;;; ------------------------------------------------------------

(defrule ABSTRACCIO::forma-fisica-baixa
   (or (object (is-a Persona) (activitatHabitual sedentari)
               (nivell baix|mitja))
       (object (is-a Persona) (activitatHabitual ocasional)
               (nivell baix)))
   ?p <- (perfil (forma-fisica desconegut))
   =>
   (modify ?p (forma-fisica baixa)))

(defrule ABSTRACCIO::forma-fisica-mitjana
   (or (object (is-a Persona) (activitatHabitual sedentari)
               (nivell alt))
       (object (is-a Persona) (activitatHabitual ocasional)
               (nivell mitja|alt))
       (object (is-a Persona) (activitatHabitual habitual)
               (nivell baix|mitja)))
   ?p <- (perfil (forma-fisica desconegut))
   =>
   (modify ?p (forma-fisica mitjana)))

(defrule ABSTRACCIO::forma-fisica-alta
   (object (is-a Persona) (activitatHabitual habitual) (nivell alt))
   ?p <- (perfil (forma-fisica desconegut))
   =>
   (modify ?p (forma-fisica alta)))


;;; ------------------------------------------------------------
;;; 3. Fragilitat  (grup-edat + forma-fisica -> fragilitat)
;;; REGLA ENCADENADA: no mira la Persona sino el que ja han deduit
;;; les regles dels apartats 1 i 2.
;;; Una persona molt gran amb forma fisica baixa es considera fragil.
;;; [CRITERI PROPI] -> validar amb "Ejercicio fisico es salud" cap. 2
;;; (Envejecimiento y fragilidad).
;;; PENDENT: quan el questionari pregunti per caigudes i mobilitat,
;;; afegir-les com a condicions de fragilitat.
;;; ------------------------------------------------------------

(defrule ABSTRACCIO::fragilitat-si
   ?p <- (perfil (grup-edat molt-gran)
                 (forma-fisica baixa)
                 (fragilitat desconegut))
   =>
   (modify ?p (fragilitat si)))

(defrule ABSTRACCIO::fragilitat-no
   ?p <- (perfil (grup-edat ?g&~desconegut)
                 (forma-fisica ?f&~desconegut)
                 (fragilitat desconegut))
   (test (not (and (eq ?g molt-gran) (eq ?f baixa))))
   =>
   (modify ?p (fragilitat no)))


;;; ------------------------------------------------------------
;;; 4. Franja de temps  (tempsDisponible -> franja-temps)
;;; L'enunciat fixa sessions de 30 a 90 minuts.
;;; [CRITERI PROPI] per als talls 45 i 60.
;;; ------------------------------------------------------------

(defrule ABSTRACCIO::franja-temps-curta
   (object (is-a Persona) (tempsDisponible ?t&:(< ?t 45)))
   ?p <- (perfil (franja-temps desconegut))
   =>
   (modify ?p (franja-temps curta)))

(defrule ABSTRACCIO::franja-temps-mitjana
   (object (is-a Persona) (tempsDisponible ?t&:(>= ?t 45)&:(<= ?t 60)))
   ?p <- (perfil (franja-temps desconegut))
   =>
   (modify ?p (franja-temps mitjana)))

(defrule ABSTRACCIO::franja-temps-llarga
   (object (is-a Persona) (tempsDisponible ?t&:(> ?t 60)))
   ?p <- (perfil (franja-temps desconegut))
   =>
   (modify ?p (franja-temps llarga)))


;;; ------------------------------------------------------------
;;; 5. Restriccions  (malalties -> restriccions)
;;; Per a cada malaltia de la persona i per a cada flag prohibit
;;; d'aquella malaltia (Malaltia.flagsProhibits, a l'ontologia),
;;; l'afegeix a perfil.restriccions si encara no hi es.
;;; CLIPS dispara la regla una vegada per cada parella
;;; (malaltia, flag): no cal cap bucle.
;;; Font: els flagsProhibits de cada malaltia (instancies .pins).
;;; ------------------------------------------------------------

(defrule ABSTRACCIO::afegir-restriccio
   (object (is-a Persona) (malalties $? ?m $?))
   (object (is-a Malaltia) (name ?m) (flagsProhibits $? ?flag $?))
   ?p <- (perfil (restriccions $?r&:(not (member$ ?flag ?r))))
   =>
   (modify ?p (restriccions ?r ?flag)))


;;; ------------------------------------------------------------
;;; 6. Traca: mostra el perfil un cop acabada l'abstraccio.
;;; Salience baixa: s'executa quan ja no queda cap altra regla.
;;; Util per provar el prototip; es pot treure a la versio final.
;;; ------------------------------------------------------------

(defrule ABSTRACCIO::mostrar-perfil
   (declare (salience -10))
   (perfil (grup-edat ?g) (forma-fisica ?f) (fragilitat ?fr)
           (franja-temps ?t) (restriccions $?r))
   =>
   (printout t crlf "===== PERFIL ABSTRACTE =====" crlf
               "Grup d'edat:   " ?g crlf
               "Forma fisica:  " ?f crlf
               "Fragilitat:    " ?fr crlf
               "Franja temps:  " ?t crlf
               "Restriccions:  " (implode$ ?r) crlf))
