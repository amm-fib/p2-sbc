;;; ============================================================
;;; Modul PREGUNTES
;;; Recull i valida les dades de l'usuari.
;;; Guarda les respostes en una instancia de Persona.
;;; ============================================================

(defmodule PREGUNTES (import MAIN ?ALL))


;;; Llegeix un enter dins d'un interval.
(deffunction PREGUNTES::llegir-enter (?min ?max)
   (bind ?valor (read))

   (while (or (not (integerp ?valor))
              (< ?valor ?min)
              (> ?valor ?max)) do
      (printout t "Valor invalid. Introdueix un enter entre "
                  ?min " i " ?max ": ")
      (bind ?valor (read))
   )

   (return ?valor)
)


;;; Llegeix una resposta si/no.
(deffunction PREGUNTES::llegir-si-no ()
   (bind ?valor (read))

   (while (and (neq ?valor si) (neq ?valor no)) do
      (printout t "Resposta invalida. Introdueix si o no: ")
      (bind ?valor (read))
   )

   (return ?valor)
)


;;; Pregunta les dades i crea la instancia de Persona.
(defrule PREGUNTES::demanar-dades
   =>
   (printout t crlf "===== QUESTIONARI =====" crlf)

   ; 1. Edat
   (printout t crlf "1. Quina edat tens? (65-120): ")
   (bind ?edat (llegir-enter 65 120))

   ; 2. Activitat habitual
   (printout t crlf
      "2. Amb quina frequencia fas activitat fisica?" crlf
      "   1. Sedentari" crlf
      "   2. Ocasional (1-2 dies/setmana)" crlf
      "   3. Habitual (3 o mes dies/setmana)" crlf
      "Opcio: ")

   (bind ?opcio (llegir-enter 1 3))
   (bind ?activitat (nth$ ?opcio
      (create$ sedentari ocasional habitual)))

   ; 3. Nivell de condicio fisica
   (printout t crlf
      "3. Quin nivell de condicio fisica tens?" crlf
      "   1. Baix" crlf
      "   2. Mitja" crlf
      "   3. Alt" crlf
      "Opcio: ")

   (bind ?opcio (llegir-enter 1 3))
   (bind ?nivell (nth$ ?opcio
      (create$ baix mitja alt)))

   ; 4. Malalties
   (printout t crlf
      "4. Tens alguna d'aquestes malalties diagnosticades?"
      crlf)

   (bind ?malalties (create$))

   (printout t "   Hipertensio? (si/no): ")
   (if (eq (llegir-si-no) si) then
      (bind ?malalties
         (create$ ?malalties [hipertensio])))

   (printout t "   Artrosi? (si/no): ")
   (if (eq (llegir-si-no) si) then
      (bind ?malalties
         (create$ ?malalties [artrosi])))

   (printout t "   Osteoporosi? (si/no): ")
   (if (eq (llegir-si-no) si) then
      (bind ?malalties
         (create$ ?malalties [osteoporosi])))

   ; 5. Dies disponibles
   (printout t crlf
      "5. Quants dies a la setmana pots fer exercici? (3-7): ")
   (bind ?dies (llegir-enter 3 7))

   ; 6. Temps disponible
   (printout t crlf
      "6. De quant temps disposes per sessio? (30-90 minuts): ")
   (bind ?temps (llegir-enter 30 90))

   ; Creacio de la persona
   (make-instance persona of Persona
      (edat ?edat)
      (activitatHabitual ?activitat)
      (nivell ?nivell)
      (malalties ?malalties)
      (diesDisponibles ?dies)
      (tempsDisponible ?temps)
   )

   (printout t crlf "Dades registrades correctament!" crlf)
)
