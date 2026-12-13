(defmodule CLASSIFICACIO (import MAIN ?ALL))


;;; Les regles s'executen per capes amb la saliencia (S6)
;;;   40  motius de bloqueig (S1-S3)
;;;   30  motius d'adaptacio (S4)
;;;   20  estat de seguretat (S5)
;;;   15  limit de durada
;;;   10  intensitat, capacitats i minuts
;;;    0  intensitat final i tornada mes llarga (N10)
;;; Si cal valoracio professional, no es calculen les necessitats


;;; Taula de durades (rangs de SEH-LELHA p. 36)

(deftemplate CLASSIFICACIO::durada
   (slot total (type INTEGER))
   (slot escalfament (type INTEGER))
   (slot principal (type INTEGER))
   (slot tornada (type INTEGER))
)

(deffacts CLASSIFICACIO::taula-durades
   (durada (total 30) (escalfament 5)  (principal 20) (tornada 5))
   (durada (total 45) (escalfament 10) (principal 30) (tornada 5))
   (durada (total 60) (escalfament 10) (principal 40) (tornada 10))
   (durada (total 75) (escalfament 10) (principal 55) (tornada 10))
   (durada (total 90) (escalfament 15) (principal 60) (tornada 15))
)

;;; Durada maxima per alguna circumstancia de la persona
(deftemplate CLASSIFICACIO::limit-durada
   (slot minuts (type INTEGER))
   (slot motiu (type STRING))
)

;;; Marca que ja s'ha allargat la tornada a la calma (N10)
(deftemplate CLASSIFICACIO::tornada-allargada
   (slot minuts (type INTEGER))
)


;;; Motius de bloqueig

;;; Simptoma d'alarma (S1)
(defrule CLASSIFICACIO::s1-simptoma-alarma
   (declare (salience 40))
   (object (is-a Persona) (sintomesAlarma $? ?s $?))
   (sintoma (codi ?s) (text ?text))
   =>
   (assert (motiu (tipus bloqueig) (codi S1)
      (text (str-cat "Simptoma d'alarma: " ?text))))
)

;;; Malaltia no controlada (S2)
(defrule CLASSIFICACIO::s2-malaltia-no-controlada
   (declare (salience 40))
   (object (is-a Persona) (estatMalalties no-controlades))
   =>
   (assert (motiu (tipus bloqueig) (codi S2)
      (text "Alguna malaltia cronica no esta controlada")))
)

;;; No se sap si les malalties estan controlades (S2, A4)
(defrule CLASSIFICACIO::s2-control-desconegut
   (declare (salience 40))
   (object (is-a Persona) (estatMalalties desconegut))
   =>
   (assert (motiu (tipus bloqueig) (codi S2)
      (text "No se sap si les malalties croniques estan controlades")))
)

;;; Dues caigudes o mes (S3)
(defrule CLASSIFICACIO::s3-caigudes-recurrents
   (declare (salience 40))
   (object (is-a Persona) (caigudes recurrents))
   =>
   (assert (motiu (tipus bloqueig) (codi S3)
      (text "Ha caigut dues vegades o mes durant l'ultim any; cal valorar-ne la causa")))
)

;;; Mobilitat dependent: necessita valoracio individual
(defrule CLASSIFICACIO::s3-mobilitat-dependent
   (declare (salience 40))
   (object (is-a Persona) (mobilitat dependent))
   =>
   (assert (motiu (tipus bloqueig) (codi S3)
      (text "Necessita ajuda d'una altra persona per caminar; cal valoracio professional")))
)

;;; Caiguda amb lesio: cal comprovar la recuperacio
(defrule CLASSIFICACIO::s3-caiguda-amb-lesio
   (declare (salience 40))
   (object (is-a Persona) (caigudes una-amb-lesio))
   =>
   (assert (motiu (tipus bloqueig) (codi S3)
      (text "Ha patit una caiguda amb lesio; cal valoracio abans de generar el programa")))
)


;;; Motius d'adaptacio (S4)

;;; Malalties controlades
(defrule CLASSIFICACIO::s4-malalties-controlades
   (declare (salience 30))
   (object (is-a Persona) (estatMalalties controlades))
   =>
   (assert (motiu (tipus adaptacio) (codi S4)
      (text "Te malalties croniques controlades: s'eviten els exercicis contraindicats")))
)

;;; Mobilitat reduida
(defrule CLASSIFICACIO::s4-mobilitat-reduida
   (declare (salience 30))
   (object (is-a Persona) (mobilitat ?m&limitada|amb-suport))
   =>
   (assert (motiu (tipus adaptacio) (codi S4)
      (text (str-cat "Mobilitat reduida (" ?m ")"))))
)

;;; Persona fragil
(defrule CLASSIFICACIO::s4-fragilitat
   (declare (salience 30))
   (perfil (fragilitat si))
   =>
   (assert (motiu (tipus adaptacio) (codi S4)
      (text "Persona fragil: nomes exercicis d'equilibri amb suport")))
)

;;; Una caiguda
(defrule CLASSIFICACIO::s4-caiguda
   (declare (salience 30))
   (object (is-a Persona) (caigudes una-lleu))
   =>
   (assert (motiu (tipus adaptacio) (codi S4)
      (text "Ha caigut una vegada durant l'ultim any")))
)

;;; Inestabilitat
(defrule CLASSIFICACIO::s4-inestabilitat
   (declare (salience 30))
   (object (is-a Persona) (problemesEquilibri si))
   =>
   (assert (motiu (tipus adaptacio) (codi S4)
      (text "Es sent inestable o te por de caure")))
)

;;; Falten dades (A4)
(defrule CLASSIFICACIO::s4-dades-desconegudes
   (declare (salience 30))
   (dada-desconeguda (camp ?c&caigudes|problemesEquilibri))
   =>
   (assert (motiu (tipus adaptacio) (codi S4)
      (text (str-cat "Dada desconeguda (" ?c "): s'aplica el criteri mes prudent"))))
)


;;; Estat de seguretat final. Si hi ha algun bloqueig, preval (S5)

(defrule CLASSIFICACIO::seguretat-bloqueig
   (declare (salience 20))
   (exists (motiu (tipus bloqueig)))
   (not (seguretat))
   =>
   (assert (seguretat (estat valoracio-professional)))
)

(defrule CLASSIFICACIO::seguretat-adaptat
   (declare (salience 20))
   (not (motiu (tipus bloqueig)))
   (exists (motiu (tipus adaptacio)))
   (not (seguretat))
   =>
   (assert (seguretat (estat adaptat)))
)

(defrule CLASSIFICACIO::seguretat-normal
   (declare (salience 20))
   (not (motiu (tipus bloqueig)))
   (not (motiu (tipus adaptacio)))
   (not (seguretat))
   =>
   (assert (seguretat (estat normal)))
)


;;; Definicions de la intensitat
;;; Cada regla proposa una intensitat. Mai elevada (N4)

;;; Nivell funcional molt baix (N1)
(defrule CLASSIFICACIO::n1-nivell-molt-baix
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (perfil (nivell-funcional molt-baix))
   =>
   (assert (proposta-intensitat (valor lleugera)
      (motiu "Nivell funcional molt baix")))
)

;;; Nivell funcional baix (N1)
(defrule CLASSIFICACIO::n1-nivell-baix
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (perfil (nivell-funcional baix))
   =>
   (assert (proposta-intensitat (valor lleugera)
      (motiu "Nivell funcional baix")))
)

;;; Nivell moderat o alt sense activitat regular (N2)
;;; Ocasional no es regular
(defrule CLASSIFICACIO::n2-sense-activitat-regular
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (perfil (nivell-funcional moderat|alt))
   (object (is-a Persona) (activitatHabitual sedentari|ocasional))
   =>
   (assert (proposta-intensitat (valor lleugera)
      (motiu "No fa activitat fisica regular")))
)

;;; Nivell moderat o alt amb activitat regular (N3)
(defrule CLASSIFICACIO::n3-activitat-regular
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (perfil (nivell-funcional moderat|alt))
   (object (is-a Persona) (activitatHabitual habitual))
   =>
   (assert (proposta-intensitat (valor moderada)
      (motiu "Bon nivell funcional i activitat regular")))
)

;;; Diverses malalties (N10)
(defrule CLASSIFICACIO::n10-diverses-malalties
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (malalties ? ? $?))
   =>
   (assert (proposta-intensitat (valor lleugera)
      (motiu "Te diverses malalties croniques")))
)

;;; Intensitat final, la mes baixa de les propostes (N10)
;;; La dificultat maxima dels exercicis es 1, 2 o 3 (P2)
(defrule CLASSIFICACIO::intensitat-final
   (proposta-intensitat (valor ?v))
   (not (proposta-intensitat
           (valor ?w&:(< (ordre-intensitat ?w) (ordre-intensitat ?v)))))
   (not (intensitat))
   =>
   (assert (intensitat (valor ?v)
      (dificultat-maxima (+ 1 (ordre-intensitat ?v)))))
)


;;; Capacitats prioritaries
;;; N9 no s'aplica perque no preguntem per la rigidesa

;;; Sedentari (N6)
(defrule CLASSIFICACIO::n6-sedentari
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (activitatHabitual sedentari))
   =>
   (assert (capacitat-prioritaria (capacitat resistencia)
      (motiu "Ve d'una vida sedentaria")))
)

;;; No pot caminar 10 minuts (N6)
(defrule CLASSIFICACIO::n6-no-camina-10-minuts
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (activitatsAutonomes $?a&:(not (member$ caminar ?a))))
   =>
   (assert (capacitat-prioritaria (capacitat resistencia)
      (motiu "No pot caminar 10 minuts seguits")))
)

;;; No pot pujar escales (N7)
(defrule CLASSIFICACIO::n7-escales
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (activitatsAutonomes $?a&:(not (member$ escales ?a))))
   =>
   (assert (capacitat-prioritaria (capacitat forca)
      (motiu "Li costa pujar escales sense ajuda")))
)

;;; No es pot aixecar de la cadira (N7)
(defrule CLASSIFICACIO::n7-cadira
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona)
      (activitatsAutonomes $?a&:(not (member$ aixecar-cadira ?a))))
   =>
   (assert (capacitat-prioritaria (capacitat forca)
      (motiu "Li costa aixecar-se d'una cadira sense ajuda")))
)

;;; Inestabilitat (N8)
(defrule CLASSIFICACIO::n8-inestabilitat
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (problemesEquilibri si))
   =>
   (assert (capacitat-prioritaria (capacitat equilibri)
      (motiu "Es sent inestable o te por de caure")))
)

;;; Necessita suport per caminar (N8)
(defrule CLASSIFICACIO::n8-suport
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (mobilitat amb-suport|dependent))
   =>
   (assert (capacitat-prioritaria (capacitat equilibri)
      (motiu "Necessita suport per caminar")))
)

;;; Caigudes previes: equilibri i forca (EFS p. 28)
(defrule CLASSIFICACIO::caigudes-previes
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (caigudes una-lleu|una-amb-lesio))
   =>
   (assert (capacitat-prioritaria (capacitat equilibri)
      (motiu "Ha caigut durant l'ultim any")))
   (assert (capacitat-prioritaria (capacitat forca)
      (motiu "Ha caigut durant l'ultim any")))
)

;;; Capacitats que recomana cada malaltia (Malaltia.capacitatsRecomanades)
(defrule CLASSIFICACIO::capacitat-per-malaltia
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (malalties $? ?m $?))
   (object (is-a Malaltia) (name ?m) (nom ?nom)
      (capacitatsRecomanades $? ?c $?))
   =>
   (assert (capacitat-prioritaria (capacitat ?c)
      (motiu (str-cat "Recomanada per a: " ?nom))))
)


;;; Minuts de cada part

;;; Nivell baix o molt baix: sessions de 45 minuts com a maxim (sentit comu)
(defrule CLASSIFICACIO::limitar-durada-nivell-baix
   (declare (salience 15))
   (seguretat (estat ~valoracio-professional))
   (perfil (nivell-funcional ?n&molt-baix|baix))
   =>
   (assert (limit-durada (minuts 45)
      (motiu (str-cat "Nivell funcional " ?n))))
)

;;; Avis si el limit escurca el temps que tenia la persona
(defrule CLASSIFICACIO::avisar-durada-limitada
   (limit-durada (minuts ?l) (motiu ?m))
   (object (is-a Persona) (tempsDisponible ?t&:(> ?t ?l)))
   =>
   (assert (motiu (tipus avis) (codi DUR)
      (text (str-cat ?m ": les sessions duren com a maxim " ?l
                     " minuts, encara que en tinguis " ?t))))
)

;;; La fila mes llarga que cap en el temps i en els limits (50 min -> 45)
(defrule CLASSIFICACIO::minuts-de-la-sessio
   (declare (salience 10))
   (seguretat (estat ~valoracio-professional))
   (object (is-a Persona) (tempsDisponible ?t))
   (durada (total ?d&:(<= ?d ?t)) (escalfament ?e) (principal ?p)
      (tornada ?r))
   (not (limit-durada (minuts ?l&:(< ?l ?d))))
   (not (and (durada (total ?d2&:(<= ?d2 ?t)&:(> ?d2 ?d)))
             (not (limit-durada (minuts ?l2&:(< ?l2 ?d2))))))
   (not (minuts-sessio))
   =>
   (assert (minuts-sessio (total ?d) (escalfament ?e) (principal ?p)
      (tornada ?r)))
)

;;; Diverses malalties: 5 minuts mes de tornada a la calma (N10)
(defrule CLASSIFICACIO::n10-tornada-mes-llarga
   (object (is-a Persona) (malalties ? ? $?))
   ?m <- (minuts-sessio (principal ?p) (tornada ?r))
   (not (tornada-allargada))
   =>
   (modify ?m (principal (- ?p 5)) (tornada (+ ?r 5)))
   (assert (tornada-allargada (minuts 5)))
)
