NOM_PROJECTE = p2
FITXER_ZIP = $(NOM_PROJECTE).zip

.PHONY: zip clean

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