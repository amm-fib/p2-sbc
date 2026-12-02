(defmodule SORTIDA (import MAIN ?ALL))


;;; Mostrar la sessio generada

(defrule SORTIDA::mostrar-sessio
   (resultat-sessio (estat correcta))
   =>
   (printout t crlf
      "===== EL TEU PLA D'AVUI =====" crlf
      "Dia: 1" crlf)

   (bind ?sessio [sessio-1])
   (bind ?parts (send ?sessio get-parts))

   (foreach ?part ?parts
      (printout t crlf
         "Part: " (send ?part get-tipus) crlf
         "Durada: " (send ?part get-duradaMin)
         " minuts" crlf)

      (foreach ?exercici (send ?part get-exercicis)
         (printout t
            "  - " (send ?exercici get-nom)
            " (" (send ?exercici get-duradaMin)
            " min)" crlf)
      )
   )

   (printout t crlf
      "===========================" crlf)
)


;;; Informar si no s'ha pogut generar la sessio

(defrule SORTIDA::mostrar-sessio-insuficient
   (resultat-sessio (estat insuficient))
   =>
   (printout t crlf
      "Amb aquests exercicis no es pot muntar "
      "una sessio completa i correcta."
      crlf)
)