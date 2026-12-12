;;; FUNCIONS D'ORDRE
;;; Per quedar-se amb el valor mes baix quan hi ha diversos criteris (A3, N10)

(deffunction MAIN::ordre-nivell (?n)
   (switch ?n
      (case molt-baix then 1)
      (case baix then 2)
      (case moderat then 3)
      (case alt then 4)
      (default 0))
)

(deffunction MAIN::ordre-intensitat (?i)
   (switch ?i
      (case molt-lleugera then 1)
      (case lleugera then 2)
      (case moderada then 3)
      (default 0))
)


;;; SIMPTOMES D'ALARMA
;;; Els fan servir PREGUNTES, CLASSIFICACIO (S1) i SORTIDA
(deftemplate MAIN::sintoma
   (slot codi (type SYMBOL))
   (slot ordre (type INTEGER))
   (slot text (type STRING))
)

;;; Simptomes pels quals no es pot fer exercici (S1)
;;; Els quatre primers surten de l'EFS (p. 48-50), la lesio es sentit comu
(deffacts MAIN::sintomes-alarma
   (sintoma (codi dolor-toracic) (ordre 1)
      (text "Dolor o pressio al pit"))
   (sintoma (codi desmai) (ordre 2)
      (text "Marejos forts o perdua de coneixement"))
   (sintoma (codi dispnea-repos) (ordre 3)
      (text "Falta d'aire en repos o amb esforcos molt petits"))
   (sintoma (codi malaltia-aguda) (ordre 4)
      (text "Una malaltia aguda ara mateix (febre, grip, infeccio)"))
   (sintoma (codi lesio-recent) (ordre 5)
      (text "Una lesio, fractura o operacio recent"))
)


;;; PERFIL ABSTRACTE de la persona
;;; Resultat del subproblema d'ABSTRACCIO. Tots els slots comencen a "desconegut"
(deftemplate MAIN::perfil
   ;; Nivell funcional. El criteri mes baix de tots (A1-A4)
   (slot nivell-funcional
      (type SYMBOL)
      (allowed-symbols desconegut molt-baix baix moderat alt)
      (default desconegut))

   ;; Etapa del programa. Iniciacio si la persona es sedentaria (A5)
   (slot etapa
      (type SYMBOL)
      (allowed-symbols desconegut iniciacio continuacio)
      (default desconegut))

   ;; Grup d'edat (a partir de Persona.edat)
   (slot grup-edat
      (type SYMBOL)
      (allowed-symbols desconegut jove-gran gran molt-gran)
      (default desconegut))

   ;; Fragilitat. Deduida a partir de l'edat, la mobilitat i les caigudes
   ;; (A6, regla encadenada que depen d'altres abstraccions)
   (slot fragilitat
      (type SYMBOL)
      (allowed-symbols desconegut si no)
      (default desconegut))

   ;; Riscos que la persona NO pot assumir. Unio dels flagsProhibits
   ;; de totes les seves malalties. REFINAMENT descartara els
   ;; exercicis amb algun flagsRisc que hi aparegui.
   (multislot restriccions
      (type SYMBOL)
      (default (create$))))


;;; Fets auxiliars de l'abstraccio

;;; Una resposta "no ho se" de la persona (A4)
(deftemplate MAIN::dada-desconeguda
   (slot camp
      (type SYMBOL)
      (allowed-symbols caigudes problemesEquilibri estatMalalties))
)

;;; Nivell funcional segons un sol criteri. El final es el mes baix (A3)
(deftemplate MAIN::criteri-nivell
   (slot criteri
      (type SYMBOL)
      (allowed-symbols autonomia mobilitat activitat dades-incompletes))
   (slot valor
      (type SYMBOL)
      (allowed-symbols molt-baix baix moderat alt))
)


;;; Resultats classificacio (seguretat)

;;; Motiu d'una decisio, amb el text que mostrara SORTIDA
;;;   bloqueig    cal una valoracio professional (S1-S3)
;;;   adaptacio   es genera el programa, pero adaptat (S4)
;;;   avis        REFINAMENT ha hagut de canviar el pla
;;;   no-generat  REFINAMENT no ha pogut omplir una part (P8)
(deftemplate MAIN::motiu
   (slot tipus
      (type SYMBOL)
      (allowed-symbols bloqueig adaptacio avis no-generat))
   (slot codi
      (type SYMBOL))
   (slot text
      (type STRING))
)

;;; Estat de seguretat final. Se'n crea un de sol, amb valor explicit,
;;; quan ja s'han comprovat tots els motius. Si hi ha algun bloqueig,
;;; preval el bloqueig (S5)
(deftemplate MAIN::seguretat
   (slot estat
      (type SYMBOL)
      (allowed-symbols normal adaptat valoracio-professional))
)


;;; Resultats classificacio (necessitats)

;;; Intensitat que proposa una regla. La final es la mes baixa (N10)
(deftemplate MAIN::proposta-intensitat
   (slot valor
      (type SYMBOL)
      (allowed-symbols molt-lleugera lleugera moderada))
   (slot motiu
      (type STRING))
)

;;; Intensitat final. "elevada" no es un valor permes (N4).
;;; Dificultat maxima 1, 2 o 3 segons la intensitat (P2)
(deftemplate MAIN::intensitat
   (slot valor
      (type SYMBOL)
      (allowed-symbols molt-lleugera lleugera moderada))
   (slot dificultat-maxima
      (type INTEGER)
      (range 1 3))
)

;;; Capacitat a prioritzar, amb el motiu (N6-N9). Hi pot haver
;;; diversos fets per a la mateixa capacitat, un per motiu
(deftemplate MAIN::capacitat-prioritaria
   (slot capacitat
      (type SYMBOL)
      (allowed-symbols resistencia forca equilibri flexibilitat))
   (slot motiu
      (type STRING))
)

;;; Minuts de cada part de la sessio (taula de l'apartat 3.5).
;;; Si el temps no hi es, s'agafa la fila inferior (50 min -> 45)
(deftemplate MAIN::minuts-sessio
   (slot total (type INTEGER) (range 30 90))
   (slot escalfament (type INTEGER) (range 1 90))
   (slot principal (type INTEGER) (range 1 90))
   (slot tornada (type INTEGER) (range 1 90))
)


;;; Fets auxiliars del refinament

;;; Exercici que la persona pot fer (P1, P2, N4)
(deftemplate MAIN::apte
   (slot exercici (type INSTANCE-NAME))
)

;;; Exercici que no pot fer, amb el motiu
(deftemplate MAIN::descartat
   (slot exercici (type INSTANCE-NAME))
   (slot motiu (type STRING))
)

;;; Vegades que s'ha fet servir un exercici. Es tria el menys usat (P7)
(deftemplate MAIN::us-exercici
   (slot exercici (type INSTANCE-NAME))
   (slot vegades (type INTEGER) (default 0))
)

;;; Tros d'una part que s'ha d'omplir amb exercicis d'una capacitat
;;; ("qualsevol" vol dir que serveix qualsevol capacitat)
(deftemplate MAIN::bloc
   (slot sessio (type INSTANCE-NAME))
   (slot part (type INSTANCE-NAME))
   (slot capacitat
      (type SYMBOL)
      (allowed-symbols resistencia forca equilibri flexibilitat qualsevol))
   (slot pes (type INTEGER) (default 1))
   (slot prioritzat (type SYMBOL) (allowed-symbols si no) (default no))
   ;; Ordre en que s'omple (dia * 100 + posicio dins la sessio)
   (slot ordre (type INTEGER) (default 0))
   (slot minuts (type INTEGER) (default 0))
   (slot restant (type INTEGER) (default 0))
   (slot estat
      (type SYMBOL)
      (allowed-symbols pendent obert complet traspassat incomplet)
      (default pendent))
)

;;; Exercici que ja surt en una sessio, per no repetir-lo el mateix dia
(deftemplate MAIN::exercici-sessio
   (slot sessio (type INSTANCE-NAME))
   (slot exercici (type INSTANCE-NAME))
)

;;; Minuts d'un exercici dins d'una part. Els aerobics es poden escurcar
(deftemplate MAIN::assignacio
   (slot part (type INSTANCE-NAME))
   (slot exercici (type INSTANCE-NAME))
   (slot minuts (type INTEGER))
)


;;; Resultat de la construccio del programa

;;; Si l'estat es "no-generat", hi ha almenys un motiu de tipus
;;; no-generat que ho explica (P8)
(deftemplate MAIN::resultat-programa
   (slot estat
      (type SYMBOL)
      (allowed-symbols generat no-generat))
   (slot programa
      (type INSTANCE-NAME))
)
