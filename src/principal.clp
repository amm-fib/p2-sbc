;;; ============================================================
;;; Sistema de recomanacio d'exercici fisic per a gent gran
;;; Fitxer principal del sistema
;;; ============================================================

;;; Netejar l'entorn
(clear)

;;; Carregar l'ontologia
(load "ontologia/ontologia_clips.pont")

;;; Carregar el modul de preguntes
(load "src/preguntes.clp")

;;; Inicialitzar l'entorn
(reset)

;;; Carregar les instancies de l'ontologia
(load-instances "ontologia/ontologia.pins")

;;; Executar el questionari
(focus PREGUNTES)
(run)