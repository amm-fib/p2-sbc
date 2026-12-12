NOM_PROJECTE = p2
FITXER_ZIP = $(NOM_PROJECTE).zip

.PHONY: zip clean exe proves

zip:
	@rm -f $(FITXER_ZIP)
	@cd .. && zip -r $(NOM_PROJECTE)/$(FITXER_ZIP) $(NOM_PROJECTE) \
		-x "$(NOM_PROJECTE)/.git/*" \
		   "$(NOM_PROJECTE)/*.zip" \
		   "*/__pycache__/*" \
		   "*/.DS_Store" \
		   "*/.vscode/*"
	@echo "Projecte comprimit: $(FITXER_ZIP)"

clean:
	@rm -f $(FITXER_ZIP)
	@echo "Fitxer ZIP eliminat."

exe:
	@clips -f2 src/principal.clp

# Executar tots els casos i desar la sortida a tests/resultats
proves:
	@mkdir -p tests/resultats
	@for f in tests/casos/*.txt; do \
		n=$$(basename $$f); \
		[ "$$n" = "instruccions.txt" ] && continue; \
		clips -f2 src/principal.clp < $$f > tests/resultats/$$n; \
		echo "$$n -> tests/resultats/$$n"; \
	done
