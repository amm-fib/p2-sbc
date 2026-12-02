(defmodule CLASSIFICACIO (import MAIN ?ALL))


;;; Hem simplificat la classificacio a tres nivells
;;; Les prioritats son provisionals i les revisarem amb les guies

;;; Classificacio del nivell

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


;;; Prioritzacio de les capacitats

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