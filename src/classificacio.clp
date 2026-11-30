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
   (assert (intensitat-recomanada (valor baixa)))
)

(defrule CLASSIFICACIO::classificar-nivell-mitja
   (perfil (forma-fisica mitjana))
   =>
   (assert (intensitat-recomanada (valor moderada)))
)

(defrule CLASSIFICACIO::classificar-nivell-alt
   (perfil (forma-fisica alta))
   =>
   (assert (intensitat-recomanada (valor alta)))
)


;;; 3. REGLES DE PRIORITZACIO DE CAPACITATS

(defrule CLASSIFICACIO::prioritzar-capacitats-baixa
   (perfil (forma-fisica baixa))
   =>
   (assert (capacitats-prioritaries (capacitats equilibri forca)))
)

(defrule CLASSIFICACIO::prioritzar-capacitats-mitjana
   (perfil (forma-fisica mitjana))
   =>
   (assert (capacitats-prioritaries (capacitats resistencia forca)))
)

(defrule CLASSIFICACIO::prioritzar-capacitats-alta
   (perfil (forma-fisica alta))
   =>
   (assert (capacitats-prioritaries (capacitats resistencia forca equilibri flexibilitat)))
)


;;; 4. REGLES DE CLASSIFICACIO ADDICIONALS

;;; Pendent d'implementar.


;;; ============================================================
;;; MOSTRAR RESULTATS DE LA CLASSIFICACIO
;;; ============================================================

(defrule CLASSIFICACIO::mostrar-classificacio
   (declare (salience -10))
   (intensitat-recomanada (valor ?intensitat))
   (capacitats-prioritaries (capacitats $?capacitats))
   =>
   (printout t crlf
      "===== CLASSIFICACIO =====" crlf
      "Intensitat recomanada: " ?intensitat crlf
      "Capacitats prioritaries: " (implode$ ?capacitats) crlf
      "=========================" crlf)
)