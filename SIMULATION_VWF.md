# Simulation fonctionnelle avec University Program VWF

## 1. Préparer le projet
Ouvrir le projet Quartus Prime Lite 18.1 et compiler le schéma BDF. Les noms et directions des ports doivent correspondre à ceux du fichier VWF fourni. ModelSim-Altera doit être installé et son chemin configuré dans Tools → Options → EDA Tool Options. Voir [le guide d'installation](INSTALL_UBUNTU_20_04.md).

## 2. Ouvrir les stimuli
Copier le fichier .vwf fourni dans le dossier du projet. Dans Quartus, choisir File → Open et ouvrir ce fichier. Le Simulation Waveform Editor affiche les entrées préremplies et les sorties X. Utiliser View → Fit in Window pour afficher la durée complète.

![Figure 1 — Stimuli préremplis avant simulation](images/vwf/05-prefilled-stimuli.png)

*Figure 1 — Stimuli préremplis avant simulation.*


## 3. Modifier les stimuli
Enregistrer une copie avec File → Save As avant modification. Dans Edit → Grid Size, choisir le pas adapté et activer Snap to Grid. Sélectionner un intervalle sur une entrée, puis cliquer sur l'icône 0 ou 1. Vérifier les bornes Start et End : ces champs sont des indicateurs non éditables dans cette version. Pour une horloge, sélectionner sa ligne puis utiliser la commande Clock du menu Value et vérifier période, rapport cyclique et phase sur le chronogramme. Ne pas imposer de valeurs aux sorties.

![Figure 2 — Réglage de la grille et activation de Snap to Grid](images/vwf/04-snap-to-grid.png)

*Figure 2 — Réglage de la grille et activation de Snap to Grid.*


## 4. Simuler
Dans le Waveform Editor, choisir Simulation → Run Functional Simulation. Observer les sorties calculées et comparer aux prévisions. Cette simulation fonctionnelle ne mesure pas les délais physiques. Conserver séparément le fichier de stimuli et les résultats.

## 5. Créer un VWF si nécessaire
File → New → Verification/Debugging Files → University Program VWF.

![Figure 3 — Éditeur de chronogrammes à la création du fichier](images/vwf/01-waveform-editor.png)

*Figure 3 — Éditeur de chronogrammes à la création du fichier.*

Régler Edit → Set End Time et Grid Size. Dans la colonne Name, clic droit → Insert → Insert Node or Bus → Node Finder ; filtre Pins: all, List, sélectionner les ports, bouton >> puis OK.

![Figure 4 — Sélection des ports dans Node Finder](images/vwf/02-node-finder.png)

*Figure 4 — Sélection des ports dans Node Finder.*


![Figure 5 — Entrées et sorties importées avant configuration des stimuli](images/vwf/03-imported-signals.png)

*Figure 5 — Entrées et sorties importées avant configuration des stimuli.*

Enregistrer le fichier .vwf dans le dossier du projet.

En cas d'erreur, vérifier la compilation, les noms de ports et la configuration de ModelSim. Ne pas modifier manuellement le HDL généré.
