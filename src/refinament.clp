(defmodule REFINAMENT (import MAIN ?ALL))


;;; Comprovar la compatibilitat d'un exercici

(deffunction REFINAMENT::exercici-compatible
   (?exercici ?dificultat-maxima ?restriccions)

   ; Comprovar la dificultat
   (if (> (send ?exercici get-dificultat)
          ?dificultat-maxima)
      then
      (return FALSE)
   )

   ; Comprovar els riscos prohibits
   (bind ?riscos (send ?exercici get-flagsRisc))

   (foreach ?risc ?riscos
      (if (member$ ?risc ?restriccions)
         then
         (return FALSE)
      )
   )

   (return TRUE)
)


;;; Obtenir els exercicis compatibles

(deffunction REFINAMENT::seleccionar-exercicis
   (?dificultat-maxima ?restriccions)

   (bind ?seleccionats (create$))

   (bind ?exercicis
      (find-all-instances ((?e Exercici)) TRUE)
   )

   (foreach ?exercici ?exercicis
      (if (exercici-compatible
             ?exercici
             ?dificultat-maxima
             ?restriccions)
         then
         (bind ?seleccionats
            (create$ ?seleccionats ?exercici))
      )
   )

   (return ?seleccionats)
)


;;; Filtrar els exercicis segons el perfil

(defrule REFINAMENT::filtrar-exercicis
   (intensitat-recomanada (valor ?intensitat))
   (perfil (restriccions $?restriccions))
   =>
   (bind ?dificultat-maxima
      (switch ?intensitat
         (case baixa then 1)
         (case moderada then 2)
         (case alta then 3)
         (default 1))
   )

   (bind ?seleccionats
      (seleccionar-exercicis
         ?dificultat-maxima
         ?restriccions)
   )

   (assert
      (exercicis-compatibles
         (exercicis ?seleccionats))
   )
)


;;; De moment triar un exercici aleatori d'una part
;;; A millorar

(deffunction REFINAMENT::triar-exercici
   (?exercicis ?tipus ?exclosos)

   (bind ?candidats (create$))

   (foreach ?e ?exercicis
      (if (and
            (member$ ?tipus (send ?e get-part))
            (not (member$ ?e ?exclosos)))
         then
         (bind ?candidats
            (create$ ?candidats ?e))
      )
   )

   ; No hi ha cap exercici disponible
   (if (= (length$ ?candidats) 0)
      then
      (return FALSE)
   )

   ; Retornar un candidat aleatori
   (return
      (nth$
         (random 1 (length$ ?candidats))
         ?candidats)
   )
)


;;; Construir una sessio senzilla

(deffunction REFINAMENT::construir-sessio
   (?exercicis ?temps-maxim)

   ; Triar un exercici d'escalfament
   (bind ?e1
      (triar-exercici
         ?exercicis escalfament (create$))
   )

   (if (eq ?e1 FALSE)
      then
      (return FALSE)
   )

   ; Triar un exercici principal
   (bind ?e2
      (triar-exercici
         ?exercicis principal (create$ ?e1))
   )

   (if (eq ?e2 FALSE)
      then
      (return FALSE)
   )

   ; Triar un exercici de tornada a la calma
   (bind ?e3
      (triar-exercici
         ?exercicis tornada (create$ ?e1 ?e2))
   )

   (if (eq ?e3 FALSE)
      then
      (return FALSE)
   )

   ; Calcular la durada total
   (bind ?d1 (send ?e1 get-duradaMin))
   (bind ?d2 (send ?e2 get-duradaMin))
   (bind ?d3 (send ?e3 get-duradaMin))

   (bind ?total (+ ?d1 ?d2 ?d3))

   ; Comprovar el temps disponible
   (if (> ?total ?temps-maxim)
      then
      (return FALSE)
   )

   ; Crear la part d'escalfament
   (bind ?p1
      (make-instance [part-escalfament] of Part
         (tipus escalfament)
         (duradaMin ?d1)
         (exercicis ?e1))
   )

   ; Crear la part principal
   (bind ?p2
      (make-instance [part-principal] of Part
         (tipus principal)
         (duradaMin ?d2)
         (exercicis ?e2))
   )

   ; Crear la tornada a la calma
   (bind ?p3
      (make-instance [part-tornada] of Part
         (tipus tornada)
         (duradaMin ?d3)
         (exercicis ?e3))
   )

   ; Crear la sessio del primer dia
   (make-instance [sessio-1] of Sessio
      (dia 1)
      (tipusSessio A)
      (parts ?p1 ?p2 ?p3)
   )

   (return TRUE)
)


;;; Executar la construccio de la sessio

(defrule REFINAMENT::generar-sessio
   (exercicis-compatibles (exercicis $?exercicis))
   (not (resultat-sessio))
   =>
   (bind ?temps
      (send [persona] get-tempsDisponible)
   )

   (bind ?resultat
      (construir-sessio ?exercicis ?temps)
   )

   (if ?resultat
      then
      (assert (resultat-sessio (estat correcta)))
      else
      (assert (resultat-sessio (estat insuficient)))
   )
)
