;;; ============================================================
;;; Modul CLASSIFICACIO
;;; Determina el nivell i els objectius del programa
;;; ============================================================


;;; 1. DEFINICIO DEL MODUL

(defmodule CLASSIFICACIO (import MAIN ?ALL))


;;; 2. REGLES DE CLASSIFICACIO DEL NIVELL

(defrule CLASSIFICACIO::classificar-nivell-baix
   (perfil (forma-fisica baixa))
   =>
   (assert (intensitat-recomanada baixa))
)

(defrule CLASSIFICACIO::classificar-nivell-mitja
   (perfil (forma-fisica mitjana))
   =>
   (assert (intensitat-recomanada moderada))
)

(defrule CLASSIFICACIO::classificar-nivell-alt
   (perfil (forma-fisica alta))
   =>
   (assert (intensitat-recomanada alta))
)


;;; 3. REGLES DE PRIORITZACIO DE CAPACITATS

(defrule CLASSIFICACIO::prioritzar-capacitats-baixa
   (perfil (forma-fisica baixa))
   =>
   (assert (capacitats-prioritaries equilibri forca))
)

(defrule CLASSIFICACIO::prioritzar-capacitats-mitjana
   (perfil (forma-fisica mitjana))
   =>
   (assert (capacitats-prioritaries resistencia forca))
)

(defrule CLASSIFICACIO::prioritzar-capacitats-alta
   (perfil (forma-fisica alta))
   =>
   (assert (capacitats-prioritaries resistencia forca equilibri flexibilitat))
)


;;; 4. REGLES DE CLASSIFICACIO ADDICIONALS

;;; Pendent d'implementar.


;;; ============================================================
;;; MOSTRAR RESULTATS DE LA CLASSIFICACIO
;;; ============================================================

(defrule CLASSIFICACIO::mostrar-classificacio
   (declare (salience -10))
   (intensitat-recomanada ?intensitat)
   (capacitats-prioritaries $?capacitats)
   =>
   (printout t crlf
      "===== CLASSIFICACIO =====" crlf
      "Intensitat recomanada: " ?intensitat crlf
      "Capacitats prioritaries: " (implode$ ?capacitats) crlf
      "=========================" crlf)
)