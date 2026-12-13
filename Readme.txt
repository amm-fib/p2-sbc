Execució interactiva

    Per iniciar el sistema, cal obrir un terminal i situar-se al directori principal del projecte. Des
    d'aquest directori s'executa l'ordre següent:

            clips -f2 src/principal.clp

    El sistema carrega l'ontologia, les instàncies i els diferents mòduls, i inicia el qüestionari de
    recollida de dades.

    L'usuari ha de respondre les preguntes que apareixen al terminal. Un cop introduïda la
    informació necessària, el motor d'inferència executa les regles del sistema i genera el
    resultat corresponent.

    És important executar l'ordre des del directori principal p2/, ja que les rutes dels fitxers
    carregats són relatives a aquesta ubicació.

Execució amb casos de prova

    Per facilitar les proves, es poden proporcionar les respostes al qüestionari mitjançant fitxers
    de text. Cada fitxer conté les respostes d'un perfil concret, ordenades segons la seqüència
    de preguntes del sistema.

    Per exemple:

            clips -f2 src/principal.clp < tests/casos/llm1.txt

    Aquest procediment permet repetir una prova sense haver d'introduir manualment totes les
    respostes.

    De la mateixa manera, es pot executar un segon cas:
            
            clips -f2 src/principal.clp < tests/casos/llm2.txt
