;;; preguntes.clp
;;; Modul PREGUNTES: fa les preguntes a l'usuari i guarda les respostes
;;; en una instancia de la classe Persona (definida a l'ontologia).

;;; Un modul es com una "seccio" del programa amb les seves pròpies regles.
;;; "import MAIN ?ALL" vol dir: puc fer servir tot el que hi ha a MAIN
;;; (per exemple, la classe Persona de l'ontologia).
(defmodule PREGUNTES (import MAIN ?ALL))

;;; Una regla te dues parts, separades per "=>":
;;;   a l'esquerra, les condicions ("si passa aixo...")
;;;   a la dreta, les accions ("...fes aixo").
;;; Aquesta regla no te condicions, per tant s'executa sempre, una vegada.
(defrule PREGUNTES::demanar-dades
  =>

  ;; (printout t ...) escriu per pantalla.
  ;; (read) espera que l'usuari escrigui una paraula o un numero.
  ;; (bind ?x ...) guarda el valor en una variable anomenada ?x.
  (printout t "Quina edat tens? (65 o mes) ")
  (bind ?edat (read))

  (printout t "Quin nivell de condicio fisica tens? (baix, mitja o alt) ")
  (bind ?nivell (read))

  (printout t "Quants dies a la setmana pots fer exercici? (de 3 a 7) ")
  (bind ?dies (read))

  (printout t "Tens hipertensio? (si o no) ")
  (bind ?hipertensio (read))

  (printout t "Tens osteoporosi? (si o no) ")
  (bind ?osteoporosi (read))

  (printout t "Tens artrosi? (si o no) ")
  (bind ?artrosi (read))

  ;; Preparem la llista de malalties, que comença buida: (create$) = llista buida.
  (bind ?malalties (create$))

  ;; Si la resposta ha estat "si", afegim la malaltia a la llista.
  ;; [hipertensio] es el nom de la instancia que hi ha a l'ontologia (.pins).
  (if (eq ?hipertensio si) then
    (bind ?malalties (create$ ?malalties [hipertensio])))
  (if (eq ?osteoporosi si) then
    (bind ?malalties (create$ ?malalties [osteoporosi])))
  (if (eq ?artrosi si) then
    (bind ?malalties (create$ ?malalties [artrosi])))

  ;; Creem la persona amb totes les respostes.
  ;; Es com fer "new Persona(...)" en Java: una instancia nova de la classe.
  (make-instance persona of Persona
    (edat ?edat)
    (nivell ?nivell)
    (diesDisponibles ?dies)
    (malalties ?malalties))

  (printout t crlf "Gracies! Dades guardades." crlf))
