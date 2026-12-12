SCRIPT = guessinggame.sh
README = README.md

all: $(README)

$(README): $(SCRIPT)
	@echo "# Projet Guessing Game" > $(README)
	@echo "" >> $(README)
	@echo "Ce projet a été réalisé dans le cadre du cours Unix Workbench." >> $(README)
	@echo "" >> $(README)
	@echo "## Informations d'exécution" >> $(README)
	@echo "- **Date et heure de création :** $$(date)" >> $(README)
	@echo "- **Nombre de lignes de code dans guessinggame.sh :** $$(wc -l < $(SCRIPT))" >> $(README)
	@echo "" >> $(README)
	@echo "Le script demande à l'utilisateur de deviner le nombre de fichiers dans le répertoire." >> $(README)

clean:
	rm -f $(README)
