DOCUMENTACIO PER LA PRIMERA ENTREGA OPCIONAL:

    ESTRUCTURA FUNCIONAL DE L'ENTREGA:
Hem decidit separar el codi en 6 arxius: 1 programa principal i 5 moduls.

El programa principal s'encarrega de preparar l'entorn per l'execucio,
carregar els  moduls, la ontologia i les instancies i finalment executar 
els moduls en el ordre que hem vist al laboratori (PREGUNTES -> ABSTRACCIO ->
CLASSIFICACIO -> REFINAMENT -> SORTIDA).

    FUNCIONALITAT DELS MODULS:
Cadascun dels moduls te una funcio en concret i es comunica amb els altres.

PREGUNTES: Es el questionari que li fem al usuari i obte les dades amb les 
que treballarem als altres moduls 

ABSTRACCIO: Rep les dades concretes del usuari i les transforma en un perfil 
mes generalitzat 

CLASSIFICACIO: Rep el perfil abstracte i determina quines caracteristiques
hauran de tenir tant els exercicis que proposarem com les sessions a 
planificar

REFINAMENT: Rep la informacio de classificacio i s'encarrega de escollir
els exercicis concrets compatibles i de crear les sessions (tot i que en
aquesta primera entrega no es garantitzen solucions valides)

SORTIDA: Rep la informacio de refinament i simplement s'encarrega de 
compartir la informacio amb l'usuari

    ESTRUCTURA CONCRETA DELS SUBDIRECTORIS DE L'ENTREGA:
/src: Conte els 6 arxius explicats abans, 1 programa principal i 5 moduls 

/ontologia: Conte la ontologia exportada de protege i un arxiu .sh que fa 
de pont perque CLIPS la pugui entendre i processar. Tambe conte les instancies
de l'ontologia

/tests: Conte les instruccions sobre com ha de ser un arxiu d'input valid, i dos 
casos concrets generats amb LLM. Posteriorment, quan ampliem el projecte, les 
instruccions les haurem de modificar i afegirem mes casos de prova

/util: Conte les fonts de coneixement expert. Amb l'entrega final haurem de decidir 
si volem posar aqui la conversa amb el LLM o creem un nou directori /docs.

Makefile: De moment nomes de dos regles:
    make zip: Serveix per fer un zip del projecte
    make exe: Serveix per executar el programa sense arxiu d'input

.gitignore: Arxiu relacionat amb git per poder excloure certs arxius i directoris
de git 

README.txt: Es aquest arxiu