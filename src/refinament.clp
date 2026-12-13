;;; El refinament es fa en tres moduls
;;;   FILTRATGE     exercicis que pot fer la persona (SP5a)
;;;   PLANIFICACIO  dies, tipus de sessio i minuts (SP5b)
;;;   CONSTRUCCIO   omplir les parts amb exercicis (SP5c)
;;; REFINAMENT els dona el focus i despres decideix el resultat.
;;; No es tria res a l'atzar


(defmodule REFINAMENT (import MAIN ?ALL))
(defmodule FILTRATGE (import MAIN ?ALL))
(defmodule PLANIFICACIO (import MAIN ?ALL))
(defmodule CONSTRUCCIO (import MAIN ?ALL))


;;; Coordinacio

;;; Construir el programa si no cal valoracio professional (S5)
(defrule REFINAMENT::iniciar-construccio
   (seguretat (estat normal|adaptat))
   (intensitat)
   (minuts-sessio)
   (not (object (is-a Programa)))
   =>
   (focus FILTRATGE PLANIFICACIO CONSTRUCCIO)
)

;;; Alguna part no s'ha pogut omplir (P8)
(defrule REFINAMENT::programa-no-generat
   (exists (motiu (tipus no-generat)))
   (not (resultat-programa))
   =>
   (assert (resultat-programa (estat no-generat)))
)

;;; Totes les parts estan omplertes
(defrule REFINAMENT::programa-generat
   (object (is-a Programa) (name ?pr) (sessions ? $?))
   (not (bloc (estat pendent|obert)))
   (not (motiu (tipus no-generat)))
   (not (resultat-programa))
   =>
   (assert (resultat-programa (estat generat) (programa ?pr)))
)


;;; Filtratge
;;; Primer es descarten exercicis (saliencia 10) i els que queden son aptes

;;; Contraindicat per alguna malaltia (P1)
(defrule FILTRATGE::descartar-contraindicat
   (declare (salience 10))
   (perfil (restriccions $? ?flag $?))
   (object (is-a Exercici) (name ?e) (flagsRisc $? ?flag $?))
   =>
   (assert (descartat (exercici ?e)
      (motiu (str-cat "contraindicat (" ?flag ")"))))
)

;;; Massa dificil per a la intensitat (P2)
(defrule FILTRATGE::descartar-massa-dificil
   (declare (salience 10))
   (intensitat (dificultat-maxima ?max))
   (object (is-a Exercici) (name ?e) (dificultat ?d&:(> ?d ?max)))
   =>
   (assert (descartat (exercici ?e)
      (motiu (str-cat "dificultat " ?d " (maxim " ?max ")"))))
)

;;; Intensitat elevada (N4)
(defrule FILTRATGE::descartar-intensitat-elevada
   (declare (salience 10))
   (object (is-a Exercici) (name ?e) (intensitat elevada))
   =>
   (assert (descartat (exercici ?e) (motiu "intensitat elevada")))
)

;;; Intensitat superior a la recomanada
(defrule FILTRATGE::descartar-intensitat-superior
   (declare (salience 10))
   (intensitat (valor ?recomanada))
   (object (is-a Exercici) (name ?e) (intensitat ?i))
   (test (and
      (neq ?i elevada)
      (> (ordre-intensitat ?i)
         (ordre-intensitat ?recomanada))))
   =>
   (assert (descartat (exercici ?e)
      (motiu "intensitat superior a la recomanada")))
)

;;; Persona fragil: equilibri sense suport (sentit comu)
(defrule FILTRATGE::descartar-equilibri-sense-suport
   (declare (salience 10))
   (perfil (fragilitat si))
   (object (is-a Exercici) (name ?e) (capacitat equilibri) (suport cap))
   =>
   (assert (descartat (exercici ?e)
      (motiu "equilibri sense suport (persona fragil)")))
)

;;; Persona fragil: risc de caiguda sense suport (sentit comu)
(defrule FILTRATGE::descartar-risc-caiguda-sense-suport
   (declare (salience 10))
   (perfil (fragilitat si))
   (object (is-a Exercici) (name ?e) (flagsRisc $? caiguda $?)
      (suport cap))
   =>
   (assert (descartat (exercici ?e)
      (motiu "risc de caiguda sense suport (persona fragil)")))
)

;;; Mobilitat reduida: res amb impacte (sentit comu)
(defrule FILTRATGE::descartar-impacte-mobilitat-reduida
   (declare (salience 10))
   (object (is-a Persona) (mobilitat amb-suport|dependent))
   (object (is-a Exercici) (name ?e) (impacte ~nul))
   =>
   (assert (descartat (exercici ?e)
      (motiu "te impacte (mobilitat reduida)")))
)

;;; Mobilitat reduida: res dret sense suport, menys els aerobics com
;;; caminar (exemple de l'apartat 3.3)
(defrule FILTRATGE::descartar-dret-sense-suport
   (declare (salience 10))
   (object (is-a Persona) (mobilitat amb-suport|dependent))
   (object (is-a Exercici) (name ?e) (posicio dret) (suport cap)
      (capacitat ~resistencia))
   =>
   (assert (descartat (exercici ?e)
      (motiu "dret i sense suport (mobilitat reduida)")))
)

;;; Depen d'una altra persona: tampoc aerobics drets sense suport
;;; (sentit comu)
(defrule FILTRATGE::descartar-dret-dependent
   (declare (salience 10))
   (object (is-a Persona) (mobilitat dependent))
   (object (is-a Exercici) (name ?e) (posicio dret) (suport cap)
      (capacitat resistencia))
   =>
   (assert (descartat (exercici ?e)
      (motiu "dret i sense suport (necessita ajuda per caminar)")))
)

;;; Els exercicis no descartats son aptes, amb el comptador d'us a 0
(defrule FILTRATGE::exercici-apte
   (intensitat)
   (object (is-a Exercici) (name ?e))
   (not (descartat (exercici ?e)))
   =>
   (assert (apte (exercici ?e)))
   (assert (us-exercici (exercici ?e) (vegades 0)))
)


;;; Planificacio

;;; Calendari de la setmana segons els dies disponibles (P3-P6)
;;; A aerobica, B forca, C mixta, D suau. Un valor per dia, de dilluns
;;; a diumenge
(deftemplate PLANIFICACIO::calendari
   (slot dies (type INTEGER))
   (multislot tipus (type SYMBOL) (allowed-symbols A B C D descans))
)

(deffacts PLANIFICACIO::calendaris
   (calendari (dies 3) (tipus C descans C descans C descans descans))
   (calendari (dies 4) (tipus C A descans C A descans descans))
   (calendari (dies 5) (tipus C A B A C descans descans))
   (calendari (dies 6) (tipus C A B A C D descans))
   (calendari (dies 7) (tipus C A B A C A D))
)

;;; Capacitats de la part principal de cada tipus de sessio, amb el pes
(deftemplate PLANIFICACIO::composicio
   (slot tipus (type SYMBOL))
   (slot capacitat (type SYMBOL))
   (slot pes (type INTEGER))
   (slot posicio (type INTEGER))
)

(deffacts PLANIFICACIO::composicions
   (composicio (tipus A) (capacitat resistencia) (pes 3) (posicio 11))
   (composicio (tipus A) (capacitat equilibri)   (pes 1) (posicio 13))
   (composicio (tipus B) (capacitat forca)       (pes 2) (posicio 12))
   (composicio (tipus B) (capacitat equilibri)   (pes 1) (posicio 13))
   (composicio (tipus C) (capacitat resistencia) (pes 1) (posicio 11))
   (composicio (tipus C) (capacitat forca)       (pes 1) (posicio 12))
   (composicio (tipus C) (capacitat equilibri)   (pes 1) (posicio 13))
   (composicio (tipus D) (capacitat resistencia) (pes 1) (posicio 11))
   (composicio (tipus D) (capacitat equilibri)   (pes 1) (posicio 13))
)

;;; Dia de la setmana que s'esta planificant
(deftemplate PLANIFICACIO::dia-a-planificar
   (slot dia (type INTEGER))
)

;;; Crear el programa buit i comencar pel dilluns
(defrule PLANIFICACIO::crear-programa
   (not (object (is-a Programa)))
   =>
   (make-instance programa of Programa)
   (assert (dia-a-planificar (dia 1)))
)

;;; Crear la sessio del dia segons el calendari
(defrule PLANIFICACIO::crear-sessio
   ?f <- (dia-a-planificar (dia ?d&:(<= ?d 7)))
   (object (is-a Persona) (diesDisponibles ?n))
   (calendari (dies ?n) (tipus $?cal&:(neq (nth$ ?d ?cal) descans)))
   (object (is-a Programa) (name ?pr))
   =>
   (bind ?s (make-instance (sym-cat sessio- ?d) of Sessio
               (dia ?d) (tipusSessio (nth$ ?d ?cal))))
   (slot-insert$ ?pr sessions (+ 1 (length$ (send ?pr get-sessions))) ?s)
   (modify ?f (dia (+ ?d 1)))
)

;;; Dia de descans
(defrule PLANIFICACIO::dia-de-descans
   ?f <- (dia-a-planificar (dia ?d&:(<= ?d 7)))
   (object (is-a Persona) (diesDisponibles ?n))
   (calendari (dies ?n) (tipus $?cal&:(eq (nth$ ?d ?cal) descans)))
   =>
   (modify ?f (dia (+ ?d 1)))
)

;;; Crear les tres parts de la sessio (P9)
(defrule PLANIFICACIO::crear-parts
   (object (is-a Sessio) (name ?s) (dia ?d) (parts))
   (minuts-sessio (escalfament ?me) (principal ?mp) (tornada ?mt))
   =>
   (bind ?pe (make-instance (sym-cat escalfament- ?d) of Part
                (tipus escalfament) (duradaMin ?me)))
   (bind ?pp (make-instance (sym-cat principal- ?d) of Part
                (tipus principal) (duradaMin ?mp)))
   (bind ?pt (make-instance (sym-cat tornada- ?d) of Part
                (tipus tornada) (duradaMin ?mt)))
   (send ?s put-parts ?pe ?pp ?pt)
)

;;; Bloc de l'escalfament (qualsevol exercici d'escalfament)
(defrule PLANIFICACIO::bloc-escalfament
   (object (is-a Sessio) (name ?s) (dia ?d) (parts $? ?p $?))
   (object (is-a Part) (name ?p) (tipus escalfament) (duradaMin ?m))
   (not (bloc (part ?p)))
   =>
   (assert (bloc (sessio ?s) (part ?p) (capacitat qualsevol)
      (minuts ?m) (restant ?m) (ordre (+ (* ?d 100) 1)) (estat obert)))
)

;;; Bloc de la tornada a la calma (estiraments)
(defrule PLANIFICACIO::bloc-tornada
   (object (is-a Sessio) (name ?s) (dia ?d) (parts $? ?p $?))
   (object (is-a Part) (name ?p) (tipus tornada) (duradaMin ?m))
   (not (bloc (part ?p)))
   =>
   (assert (bloc (sessio ?s) (part ?p) (capacitat flexibilitat)
      (minuts ?m) (restant ?m) (ordre (+ (* ?d 100) 20)) (estat obert)))
)

;;; Un bloc per cada capacitat de la part principal
(defrule PLANIFICACIO::blocs-principal
   (object (is-a Sessio) (name ?s) (dia ?d) (tipusSessio ?t)
      (parts $? ?p $?))
   (object (is-a Part) (name ?p) (tipus principal))
   (composicio (tipus ?t) (capacitat ?c) (pes ?w) (posicio ?pos))
   (not (bloc (part ?p) (capacitat ?c)))
   =>
   (assert (bloc (sessio ?s) (part ?p) (capacitat ?c) (pes ?w)
      (ordre (+ (* ?d 100) ?pos))))
)

;;; Si la capacitat es prioritaria, el bloc pesa mes (P7)
(defrule PLANIFICACIO::prioritzar-bloc
   ?b <- (bloc (capacitat ?c) (pes ?w) (prioritzat no) (estat pendent))
   (exists (capacitat-prioritaria (capacitat ?c)))
   =>
   (modify ?b (pes (+ ?w 1)) (prioritzat si))
)

;;; Repartir els minuts de la part principal segons el pes de cada bloc.
;;; Cada bloc te 5 minuts de base si hi caben (sentit comu)
(defrule PLANIFICACIO::repartir-minuts
   (declare (salience -10))
   ?b <- (bloc (part ?p) (pes ?w) (estat pendent))
   (object (is-a Part) (name ?p) (duradaMin ?m))
   =>
   (bind ?total 0)
   (bind ?blocs 0)
   (do-for-all-facts ((?x bloc)) (eq ?x:part ?p)
      (bind ?total (+ ?total ?x:pes))
      (bind ?blocs (+ ?blocs 1)))
   (bind ?base (if (>= ?m (* 5 ?blocs)) then 5 else 0))
   (bind ?minuts (+ ?base (div (* (- ?m (* ?base ?blocs)) ?w) ?total)))
   (modify ?b (minuts ?minuts) (restant ?minuts) (estat obert))
)


;;; Construccio
;;; Els blocs s'omplen d'un en un, per ordre

;;; Cert si el candidat 2 es millor que el 1: menys usat (P7), mes llarg
;;; o primer per ordre alfabetic
(deffunction CONSTRUCCIO::millor-candidat (?n2 ?d2 ?e2 ?n ?d ?e)
   (or (< ?n2 ?n)
       (and (= ?n2 ?n) (> ?d2 ?d))
       (and (= ?n2 ?n) (= ?d2 ?d)
            (< (str-compare (str-cat ?e2) (str-cat ?e)) 0)))
)

;;; Afegir al bloc el millor exercici apte que hi entra i que no s'ha
;;; fet aquest dia. A les sessions D, nomes dificultat 1
(defrule CONSTRUCCIO::afegir-exercici
   ?b <- (bloc (sessio ?s) (part ?p) (capacitat ?c) (restant ?r)
               (ordre ?o) (estat obert))
   (not (bloc (estat obert) (ordre ?o2&:(< ?o2 ?o))))
   (object (is-a Part) (name ?p) (tipus ?tp))
   (object (is-a Sessio) (name ?s) (tipusSessio ?ts))
   (apte (exercici ?e))
   (object (is-a Exercici) (name ?e) (part $? ?tp $?)
      (capacitat ?ce&:(or (eq ?c qualsevol) (eq ?c ?ce)))
      (duradaMin ?d&:(<= ?d ?r))
      (dificultat ?dif&:(or (neq ?ts D) (= ?dif 1))))
   (not (exercici-sessio (sessio ?s) (exercici ?e)))
   ?u <- (us-exercici (exercici ?e) (vegades ?n))
   (not (and (apte (exercici ?e2&~?e))
             (object (is-a Exercici) (name ?e2) (part $? ?tp $?)
                (capacitat ?ce2&:(or (eq ?c qualsevol) (eq ?c ?ce2)))
                (duradaMin ?d2&:(<= ?d2 ?r))
                (dificultat ?dif2&:(or (neq ?ts D) (= ?dif2 1))))
             (not (exercici-sessio (sessio ?s) (exercici ?e2)))
             (us-exercici (exercici ?e2)
                (vegades ?n2&:(millor-candidat ?n2 ?d2 ?e2 ?n ?d ?e)))))
   =>
   (slot-insert$ ?p exercicis (+ 1 (length$ (send ?p get-exercicis))) ?e)
   (assert (assignacio (part ?p) (exercici ?e) (minuts ?d)))
   (modify ?b (restant (- ?r ?d)))
   (modify ?u (vegades (+ ?n 1)))
   (assert (exercici-sessio (sessio ?s) (exercici ?e)))
)

;;; Si ja no hi entra cap exercici sencer, escurcar una activitat
;;; aerobica de 15 minuts o menys, fins a una tercera part com a molt
;;; (sentit comu)
(defrule CONSTRUCCIO::afegir-aerobic-escurcat
   (declare (salience -5))
   ?b <- (bloc (sessio ?s) (part ?p) (capacitat ?c&resistencia|qualsevol)
               (restant ?r&:(>= ?r 5)) (ordre ?o) (estat obert))
   (not (bloc (estat obert) (ordre ?o2&:(< ?o2 ?o))))
   (object (is-a Part) (name ?p) (tipus ?tp))
   (object (is-a Sessio) (name ?s) (tipusSessio ?ts))
   (apte (exercici ?e))
   (object (is-a Exercici) (name ?e) (part $? ?tp $?)
      (capacitat resistencia)
      (duradaMin ?d&:(> ?d ?r)&:(<= ?d 15)&:(<= ?d (* 3 ?r)))
      (dificultat ?dif&:(or (neq ?ts D) (= ?dif 1))))
   (not (exercici-sessio (sessio ?s) (exercici ?e)))
   ?u <- (us-exercici (exercici ?e) (vegades ?n))
   (not (and (apte (exercici ?e2&~?e))
             (object (is-a Exercici) (name ?e2) (part $? ?tp $?)
                (capacitat resistencia)
                (duradaMin ?d2&:(> ?d2 ?r)&:(<= ?d2 15)&:(<= ?d2 (* 3 ?r)))
                (dificultat ?dif2&:(or (neq ?ts D) (= ?dif2 1))))
             (not (exercici-sessio (sessio ?s) (exercici ?e2)))
             (us-exercici (exercici ?e2)
                (vegades ?n2&:(millor-candidat ?n2 (- 0 ?d2) ?e2
                                               ?n (- 0 ?d) ?e)))))
   =>
   (slot-insert$ ?p exercicis (+ 1 (length$ (send ?p get-exercicis))) ?e)
   (assert (assignacio (part ?p) (exercici ?e) (minuts ?r)))
   (modify ?b (restant 0))
   (modify ?u (vegades (+ ?n 1)))
   (assert (exercici-sessio (sessio ?s) (exercici ?e)))
)

;;; Pocs minuts: 4 o menys, o una quarta part del bloc. Es queden com a
;;; pauses (sentit comu)
(deffunction CONSTRUCCIO::pocs-minuts (?r ?m)
   (or (<= ?r 4) (<= (* 4 ?r) ?m))
)

;;; Tancar el bloc quan ja no s'hi pot afegir res
(defrule CONSTRUCCIO::tancar-bloc
   (declare (salience -10))
   ?b <- (bloc (part ?p) (capacitat ?c) (minuts ?m) (restant ?r)
               (ordre ?o) (estat obert))
   (not (bloc (estat obert) (ordre ?o2&:(< ?o2 ?o))))
   (object (is-a Part) (name ?p) (tipus ?tp))
   (test (or (eq ?c qualsevol)
             (= ?r 0)
             (and (neq ?tp principal) (pocs-minuts ?r ?m))))
   =>
   (modify ?b (estat complet))
)

;;; Passar els minuts que falten a un bloc "qualsevol" de la mateixa part
(defrule CONSTRUCCIO::traspassar-a-bloc-existent
   (declare (salience -10))
   ?b <- (bloc (part ?p) (capacitat ?c&~qualsevol) (minuts ?m)
               (restant ?r&:(> ?r 0)) (ordre ?o) (estat obert))
   (not (bloc (estat obert) (ordre ?o2&:(< ?o2 ?o))))
   (object (is-a Part) (name ?p) (tipus ?tp))
   (test (or (eq ?tp principal) (not (pocs-minuts ?r ?m))))
   ?q <- (bloc (part ?p) (capacitat qualsevol) (minuts ?mq) (restant ?rq))
   =>
   (modify ?b (estat traspassat))
   (modify ?q (minuts (+ ?mq ?r)) (restant (+ ?rq ?r)) (estat obert))
   (if (not (pocs-minuts ?r ?m)) then
      (assert (motiu (tipus avis) (codi P8)
         (text (str-cat "Capacitat " ?c ": " ?r " minuts no s'han pogut omplir"
                        " amb exercicis aptes d'aquesta capacitat; s'han"
                        " completat amb altres exercicis")))))
)

;;; Igual, pero creant el bloc "qualsevol"
(defrule CONSTRUCCIO::traspassar-a-bloc-nou
   (declare (salience -10))
   ?b <- (bloc (sessio ?s) (part ?p) (capacitat ?c&~qualsevol)
               (minuts ?m) (restant ?r&:(> ?r 0)) (ordre ?o) (estat obert))
   (not (bloc (estat obert) (ordre ?o2&:(< ?o2 ?o))))
   (object (is-a Part) (name ?p) (tipus ?tp))
   (test (or (eq ?tp principal) (not (pocs-minuts ?r ?m))))
   (not (bloc (part ?p) (capacitat qualsevol)))
   =>
   (modify ?b (estat traspassat))
   (assert (bloc (sessio ?s) (part ?p) (capacitat qualsevol)
      (minuts ?r) (restant ?r) (ordre (+ ?o 5)) (estat obert)))
   (if (not (pocs-minuts ?r ?m)) then
      (assert (motiu (tipus avis) (codi P8)
         (text (str-cat "Capacitat " ?c ": " ?r " minuts no s'han pogut omplir"
                        " amb exercicis aptes d'aquesta capacitat; s'han"
                        " completat amb altres exercicis")))))
)

;;; Minuts d'exercici d'una part, sense les pauses
(deffunction CONSTRUCCIO::minuts-assignats (?p)
   (bind ?suma 0)
   (do-for-all-facts ((?a assignacio)) (eq ?a:part ?p)
      (bind ?suma (+ ?suma ?a:minuts)))
   (return ?suma)
)

;;; Part massa buida: no es genera el programa (P8)
(defrule CONSTRUCCIO::part-insuficient
   (declare (salience -20))
   (object (is-a Sessio) (dia ?d) (parts $? ?p $?))
   (object (is-a Part) (name ?p) (tipus ?tp) (duradaMin ?m))
   (not (bloc (part ?p) (estat pendent|obert)))
   (test (not (pocs-minuts (- ?m (minuts-assignats ?p)) ?m)))
   =>
   (assert (motiu (tipus no-generat) (codi P8)
      (text (str-cat "No hi ha prou exercicis compatibles per omplir la part "
                     ?tp " del dia " ?d " (" (minuts-assignats ?p) " de "
                     ?m " minuts)"))))
)
