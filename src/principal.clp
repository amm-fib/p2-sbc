;;; Netejar l'entorn
(clear)

;;; Carregar l'ontologia (load* no mostra res mentre carrega)
(load* "ontologia/ontologia_clips.pont")

;;; Carregar les plantilles dels fets de treball (perfil...)
(load* "src/coneixement.clp")

;;; Carregar els moduls (refinament.clp inclou FILTRATGE, PLANIFICACIO
;;; i CONSTRUCCIO)
(load* "src/preguntes.clp")
(load* "src/abstraccio.clp")
(load* "src/classificacio.clp")
(load* "src/refinament.clp")
(load* "src/sortida.clp")

;;; Inicialitzar l'entorn
(reset)

;;; Carregar les instancies de l'ontologia
(load-instances "ontologia/ontologia.pins")

;;; Executar els moduls en ordre
(focus PREGUNTES ABSTRACCIO CLASSIFICACIO REFINAMENT SORTIDA)
(run)
(exit)
