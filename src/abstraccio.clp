(defmodule ABSTRACCIO (import MAIN ?ALL))


;;; Les regles s'executen per capes amb la saliencia
;;;   30  crear el perfil
;;;   20  detectar les dades desconegudes
;;;   10  abstraccions directes (edat, criteris de nivell, etapa, restriccions)
;;;    0  abstraccions encadenades (nivell funcional, fragilitat)
;;;  -10  valors per defecte (fragilitat no)


;;; Crea el perfil buit (tots els slots "desconegut") quan ja
;;; existeix la Persona creada pel modul PREGUNTES.
(defrule ABSTRACCIO::crear-perfil
   (declare (salience 30))
   (object (is-a Persona))
   (not (perfil))
   =>
   (assert (perfil)))


;;; Dades que la persona no sap (A4)

(defrule ABSTRACCIO::caigudes-desconegudes
   (declare (salience 20))
   (object (is-a Persona) (caigudes desconegut))
   =>
   (assert (dada-desconeguda (camp caigudes))))

(defrule ABSTRACCIO::equilibri-desconegut
   (declare (salience 20))
   (object (is-a Persona) (problemesEquilibri desconegut))
   =>
   (assert (dada-desconeguda (camp problemesEquilibri))))

(defrule ABSTRACCIO::estat-malalties-desconegut
   (declare (salience 20))
   (object (is-a Persona) (estatMalalties desconegut))
   =>
   (assert (dada-desconeguda (camp estatMalalties))))


;;; Definicions dels grups d'edat

(defrule ABSTRACCIO::grup-edat-jove-gran
   (declare (salience 10))
   (object (is-a Persona) (edat ?e&:(< ?e 75)))
   ?p <- (perfil (grup-edat desconegut))
   =>
   (modify ?p (grup-edat jove-gran)))

(defrule ABSTRACCIO::grup-edat-gran
   (declare (salience 10))
   (object (is-a Persona) (edat ?e&:(>= ?e 75)&:(< ?e 85)))
   ?p <- (perfil (grup-edat desconegut))
   =>
   (modify ?p (grup-edat gran)))

(defrule ABSTRACCIO::grup-edat-molt-gran
   (declare (salience 10))
   (object (is-a Persona) (edat ?e&:(>= ?e 85)))
   ?p <- (perfil (grup-edat desconegut))
   =>
   (modify ?p (grup-edat molt-gran)))


;;; Criteri d'autonomia (A1)
;;; Segons quantes activitats fa sense ajuda (caminar, escales, aixecar-se)

(defrule ABSTRACCIO::criteri-autonomia
   (declare (salience 10))
   (object (is-a Persona) (activitatsAutonomes $?a))
   =>
   (bind ?valor
      (switch (length$ ?a)
         (case 3 then alt)
         (case 2 then moderat)
         (case 1 then baix)
         (default molt-baix)))
   (assert (criteri-nivell (criteri autonomia) (valor ?valor))))


;;; Criteri de mobilitat (A2)
;;; Si necessita suport per caminar, el nivell es baix o molt baix

(defrule ABSTRACCIO::criteri-mobilitat
   (declare (salience 10))
   (object (is-a Persona) (mobilitat ?m))
   =>
   (bind ?valor
      (switch ?m
         (case normal then alt)
         (case limitada then moderat)
         (case amb-suport then baix)
         (default molt-baix)))
   (assert (criteri-nivell (criteri mobilitat) (valor ?valor))))


;;; Criteri d'activitat
;;; Una persona sedentaria no pot tenir nivell alt

(defrule ABSTRACCIO::criteri-activitat
   (declare (salience 10))
   (object (is-a Persona) (activitatHabitual sedentari))
   =>
   (assert (criteri-nivell (criteri activitat) (valor moderat))))


;;; Criteri de dades incompletes (A4)
;;; Si falta alguna dada, el nivell no pot ser alt

(defrule ABSTRACCIO::criteri-dades-incompletes
   (declare (salience 10))
   (exists (dada-desconeguda))
   =>
   (assert (criteri-nivell (criteri dades-incompletes) (valor moderat))))


;;; Nivell funcional final (A3)
;;; El valor mes baix de tots els criteris. Regla encadenada, s'executa
;;; quan ja s'han afegit tots els criteris (saliencia mes baixa)

(defrule ABSTRACCIO::nivell-funcional
   (declare (salience 0))
   ?p <- (perfil (nivell-funcional desconegut))
   (criteri-nivell (valor ?v))
   (not (criteri-nivell
           (valor ?w&:(< (ordre-nivell ?w) (ordre-nivell ?v)))))
   =>
   (modify ?p (nivell-funcional ?v)))


;;; Definicions de l'etapa (A5)

(defrule ABSTRACCIO::etapa-iniciacio
   (declare (salience 10))
   (object (is-a Persona) (activitatHabitual sedentari))
   ?p <- (perfil (etapa desconegut))
   =>
   (modify ?p (etapa iniciacio)))

(defrule ABSTRACCIO::etapa-continuacio
   (declare (salience 10))
   (object (is-a Persona) (activitatHabitual ocasional|habitual))
   ?p <- (perfil (etapa desconegut))
   =>
   (modify ?p (etapa continuacio)))


;;; Definicions de fragilitat (A6)
;;; No depen nomes de l'edat. Tambe compten la mobilitat i les caigudes

(defrule ABSTRACCIO::fragilitat-mobilitat
   (object (is-a Persona) (mobilitat amb-suport|dependent))
   ?p <- (perfil (fragilitat desconegut))
   =>
   (modify ?p (fragilitat si)))

(defrule ABSTRACCIO::fragilitat-caigudes
   (object (is-a Persona) (caigudes una-amb-lesio|recurrents))
   ?p <- (perfil (fragilitat desconegut))
   =>
   (modify ?p (fragilitat si)))

;;; Molt gran i amb algun senyal de risc (regla encadenada amb grup-edat)
(defrule ABSTRACCIO::fragilitat-molt-gran
   (or (object (is-a Persona) (mobilitat limitada))
       (object (is-a Persona) (caigudes una-lleu))
       (object (is-a Persona) (problemesEquilibri si)))
   ?p <- (perfil (grup-edat molt-gran) (fragilitat desconegut))
   =>
   (modify ?p (fragilitat si)))

;;; Si cap regla anterior ha detectat fragilitat
(defrule ABSTRACCIO::fragilitat-no
   (declare (salience -10))
   ?p <- (perfil (grup-edat ~desconegut) (fragilitat desconegut))
   =>
   (modify ?p (fragilitat no)))


;;; Definicio de restriccions

(defrule ABSTRACCIO::afegir-restriccio
   (declare (salience 10))
   (object (is-a Persona) (malalties $? ?m $?))
   (object (is-a Malaltia) (name ?m) (flagsProhibits $? ?flag $?))
   ?p <- (perfil (restriccions $?r&:(not (member$ ?flag ?r))))
   =>
   (modify ?p (restriccions ?r ?flag)))
