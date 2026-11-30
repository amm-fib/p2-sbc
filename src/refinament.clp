;;; ============================================================
;;; Modul REFINAMENT
;;; ============================================================

(defmodule REFINAMENT (import MAIN ?ALL))


;;; Comprova si un exercici compleix els requisits basics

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

;;; Retorna els exercicis compatibles amb el perfil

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

;;; Executa la seleccio inicial d'exercicis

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

   (printout t crlf
      "===== EXERCICIS COMPATIBLES =====" crlf)

   (foreach ?exercici ?seleccionats
      (printout t
         "- " (send ?exercici get-nom) crlf)
   )
)