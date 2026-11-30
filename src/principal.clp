;;; ============================================================
;;; Sistema de recomanacio d'exercici fisic per a gent gran
;;; Fitxer principal del sistema
;;; ============================================================

;;; Netejar l'entorn
(clear)

;;; Carregar l'ontologia
(load "ontologia/ontologia_clips.pont")

;;; Carregar les plantilles dels fets de treball (perfil...)
(load "coneixement/coneixement.clp")

;;; Carregar els moduls
(load "src/preguntes.clp")
(load "src/abstraccio.clp")
(load "src/classificacio.clp")
(load "src/refinament.clp")
(load "src/sortida.clp")

;;; Inicialitzar l'entorn
(reset)

;;; Carregar les instancies de l'ontologia
(load-instances "ontologia/ontologia.pins")

;;; Executar els moduls en ordre (es van afegint amb els prototips)
(focus PREGUNTES ABSTRACCIO CLASSIFICACIO REFINAMENT SORTIDA)
(run)
(exit)