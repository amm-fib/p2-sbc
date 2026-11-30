;;; preguntes.clp
;;; Modul PREGUNTES: fa les preguntes a l'usuari i crea la instancia de Persona.

(defmodule PREGUNTES (import MAIN ?ALL) (export ?ALL))

;;; Pregunta un enter entre ?min i ?max i repeteix fins que sigui valid.
(deffunction PREGUNTES::pregunta-enter (?text ?min ?max)
  (printout t ?text " [" ?min "-" ?max "]: ")
  (bind ?r (read))
  (while (or (not (integerp ?r)) (< ?r ?min) (> ?r ?max)) do
    (if (eq ?r EOF) then
      (printout t crlf "Entrada tancada. Sortint." crlf)
      (exit))
    (printout t "Valor no valid. " ?text " [" ?min "-" ?max "]: ")
    (bind ?r (read)))
  ?r)

;;; Pregunta una opcio d'una llista de simbols i repeteix fins que sigui valida.
(deffunction PREGUNTES::pregunta-opcio (?text $?opcions)
  (printout t ?text " (" (implode$ ?opcions) "): ")
  (bind ?r (read))
  (while (not (member$ ?r ?opcions)) do
    (if (eq ?r EOF) then
      (printout t crlf "Entrada tancada. Sortint." crlf)
      (exit))
    (printout t "Opcio no valida. " ?text " (" (implode$ ?opcions) "): ")
    (bind ?r (read)))
  ?r)

;;; Fa les preguntes, i crea la Persona. Les malalties es pregunten una a una
;;; a partir de les instancies de Malaltia que hi ha a l'ontologia.
(defrule PREGUNTES::demanar-dades
  =>
  (printout t "--- Dades de la persona ---" crlf)
  (bind ?edat (pregunta-enter "Quina edat tens?" 65 120))
  (bind ?nivell (pregunta-opcio "Quin es el teu nivell de condicio fisica?" baix mitja alt))
  (bind ?dies (pregunta-enter "Quants dies a la setmana pots fer exercici?" 3 7))
  (bind ?malalties (create$))
  (bind ?totes (find-all-instances ((?m Malaltia)) TRUE))
  (progn$ (?m ?totes)
    (bind ?r (pregunta-opcio (str-cat "Tens " (send ?m get-nom) "?") si no))
    (if (eq ?r si) then
      (bind ?malalties (create$ ?malalties (instance-name ?m)))))
  (make-instance persona of Persona
    (edat ?edat)
    (nivell ?nivell)
    (diesDisponibles ?dies)
    (malalties ?malalties))
  (printout t crlf "Dades registrades: edat " ?edat ", nivell " ?nivell
            ", " ?dies " dies, malalties: "
            (if (= (length$ ?malalties) 0) then "cap" else (implode$ ?malalties))
            crlf))
