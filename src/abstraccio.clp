(defmodule ABSTRACCIO (import MAIN ?ALL))


;;; Crea el perfil buit (tots els slots "desconegut") quan ja
;;; existeix la Persona creada pel modul PREGUNTES.
(defrule ABSTRACCIO::crear-perfil
   (object (is-a Persona))
   (not (perfil))
   =>
   (assert (perfil)))


;;; Definicions dels grups d'edat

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


;;; Definicions de la forma fisica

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


;;; Definicions de fragilitat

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


;;; Definicions de les franges de temps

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


;;; Definicio de restriccions

(defrule ABSTRACCIO::afegir-restriccio
   (object (is-a Persona) (malalties $? ?m $?))
   (object (is-a Malaltia) (name ?m) (flagsProhibits $? ?flag $?))
   ?p <- (perfil (restriccions $?r&:(not (member$ ?flag ?r))))
   =>
   (modify ?p (restriccions ?r ?flag)))