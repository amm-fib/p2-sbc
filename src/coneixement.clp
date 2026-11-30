;;; ============================================================
;;; coneixement.clp
;;; Plantilles (deftemplates) dels fets de treball del raonament.
;;;
;;; Les dades del domini (Persona, Malaltia, Exercici...) son objectes
;;; de l'ontologia. Aqui hi ha els fets que el sistema DEDUEIX mentre
;;; raona. Es defineixen a MAIN (que exporta ?ALL) perque tots els
;;; moduls els puguin llegir i modificar.
;;; ============================================================


;;; ------------------------------------------------------------
;;; PERFIL ABSTRACTE de la persona
;;; Resultat del subproblema d'ABSTRACCIO: descriu la persona amb
;;; conceptes qualitatius a partir de les dades concretes del
;;; questionari. El fa servir CLASSIFICACIO per triar el programa.
;;;
;;; Tots els slots comencen a "desconegut"; cada regla d'abstraccio
;;; omple un slot. Aixo permet saber que queda per deduir i encadenar
;;; regles (una regla pot dependre d'un slot omplert per una altra).
;;; ------------------------------------------------------------
(deftemplate MAIN::perfil
   ;; Grup d'edat (a partir de Persona.edat)
   (slot grup-edat
      (type SYMBOL)
      (allowed-symbols desconegut jove-gran gran molt-gran)
      (default desconegut))

   ;; Forma fisica global (a partir de activitatHabitual + nivell)
   (slot forma-fisica
      (type SYMBOL)
      (allowed-symbols desconegut baixa mitjana alta)
      (default desconegut))

   ;; Fragilitat: deduida a partir de grup-edat i forma-fisica
   ;; (regla encadenada: depen d'altres abstraccions)
   (slot fragilitat
      (type SYMBOL)
      (allowed-symbols desconegut si no)
      (default desconegut))

   ;; Franja de temps per sessio (a partir de Persona.tempsDisponible)
   (slot franja-temps
      (type SYMBOL)
      (allowed-symbols desconegut curta mitjana llarga)
      (default desconegut))

   ;; Riscos que la persona NO pot assumir: unio dels flagsProhibits
   ;; de totes les seves malalties. REFINAMENT descartara els
   ;; exercicis amb algun flagsRisc que hi aparegui.
   (multislot restriccions
      (type SYMBOL)
      (default (create$))))


;;; ------------------------------------------------------------
;;; RESULTATS DE CLASSIFICACIO
;;; ------------------------------------------------------------

(deftemplate MAIN::intensitat-recomanada
   (slot valor
      (type SYMBOL)
      (allowed-symbols baixa moderada alta))
)

(deftemplate MAIN::capacitats-prioritaries
   (multislot capacitats
      (type SYMBOL)
      (allowed-symbols resistencia forca equilibri flexibilitat))
)

;;; Resultat del filtratge d'exercicis

(deftemplate MAIN::exercicis-compatibles
   (multislot exercicis
      (type INSTANCE-ADDRESS))
)

;;; Resultat de la construccio de la sessio

(deftemplate MAIN::resultat-sessio
   (slot estat
      (type SYMBOL)
      (allowed-symbols correcta insuficient))
)