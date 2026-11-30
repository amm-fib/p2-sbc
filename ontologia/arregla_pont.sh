#!/bin/sh
# Despres d'exportar de Protege a CLIPS: adapta la sintaxi a CLIPS 6.4
sed -i 's/(single-slot/(slot/g' ontologia_clips.pont
