;;; PERFIL ABSTRACTE de la persona
;;; Resultat del subproblema d'ABSTRACCIO. Tots els slots comencen a "desconegut"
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


;;; Resultats classificacio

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