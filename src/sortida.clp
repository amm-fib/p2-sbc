;;; ============================================================
;;; Modul SORTIDA
;;; Mostra els resultats del sistema expert
;;; ============================================================

(defmodule SORTIDA (import MAIN ?ALL))


;;; ------------------------------------------------------------
;;; Mostrar el resultat del primer prototip
;;; ------------------------------------------------------------

(defrule SORTIDA::mostrar-resultats
   (intensitat-recomanada (valor ?intensitat))
   (capacitats-prioritaries (capacitats $?capacitats))
   (exercicis-compatibles (exercicis $?exercicis))
   =>
   (printout t crlf
      "====================================" crlf
      "       PROGRAMA D'EXERCICIS" crlf
      "====================================" crlf crlf)

   (printout t
      "Intensitat recomanada: " ?intensitat crlf
      "Capacitats prioritaries: "
      (implode$ ?capacitats) crlf crlf)

   (printout t "Exercicis compatibles:" crlf)

   (if (= (length$ ?exercicis) 0)
      then
      (printout t "No s'han trobat exercicis compatibles." crlf)
      else
      (foreach ?exercici ?exercicis
         (printout t
            "- " (send ?exercici get-nom) crlf)
      )
   )

   (printout t crlf
      "====================================" crlf)
)