;;; prova_ontologia.clp
;;; Nomes defineix la funcio de prova (un fitxer carregat amb "load" nomes
;;; pot contenir definicions, no ordres soltes).
;;;
;;; Us, des de la carpeta on hi ha els fitxers:
;;;   clips
;;;   (clear)
;;;   (load "ontologia_provisional.pont")
;;;   (load-instances "ontologia_provisional.pins")
;;;   (load "prova_ontologia.clp")
;;;   (provar)

(deffunction provar ()
  (printout t "Malalties: " (length$ (find-all-instances ((?m Malaltia)) TRUE)) crlf)
  (printout t "Exercicis: " (length$ (find-all-instances ((?e Exercici)) TRUE)) crlf)
  (printout t "Exercicis de forca amb dificultat <= 2:" crlf)
  (do-for-all-instances ((?e Exercici))
    (and (eq ?e:capacitat forca) (<= ?e:dificultat 2))
    (printout t "  - " ?e:nom crlf))
  (make-instance persona1 of Persona (edat 70) (nivell baix) (diesDisponibles 3)
    (malalties [osteoporosi]))
  (printout t "Persona: edat " (send [persona1] get-edat)
            ", nivell " (send [persona1] get-nivell) crlf))
