# S07-E01 — Génération de l'horloge

## Objectifs pédagogiques
Produire clock à 115 200 Hz à partir de clk à 50 MHz pour le convertisseur SAR. La PLL multiplie la fréquence par 36/15625. La période de sortie vaut 8,680556 µs, avec un rapport cyclique de 50 %. L'horloge servira au séquenceur et à la transmission série.

## Prérequis
Notions d'horloge, fréquence et période ; Quartus et ModelSim opérationnels.

## Énoncé et travail demandé
Créer un projet de génération d'horloge, configurer une PLL, câbler ses ports, compiler puis simuler l'IP et le circuit complet. Observer le verrouillage.

## Critères de validation
Configuration acceptée, compilation sans erreur, période proche de 8,68 µs, rapport cyclique proche de 50 % et locked à 1 en régime établi.

## Correction commune — procédure détaillée

## 1. Créer le projet
Dans Quartus Prime Lite 18.1 (Build 625), File → New Project Wizard. Choisir le répertoire de cet exercice, le nom pll_test et la même entité de tête. Projet vide, famille MAX 10, composant 10M50DAF484C7G (DE10-Lite).
File → New → Block Diagram/Schematic File ; enregistrer pll_test.bdf. Vérifier Assignments → Settings → General → Top-level entity : pll_test.

## 2. Configurer l'IP
Dans IP Catalog, rechercher ALTPLL, créer pll_clk en VHDL. Sous Ubuntu 20.04, redimensionner immédiatement la fenêtre MegaWizard avant de modifier les champs (voir [guide Ubuntu](../../INSTALL_UBUNTU_20_04.md)).

| Paramètre | Valeur validée |
|---|---|
| Horloge d'entrée inclk0 | 50 MHz |
| Mode | Normal |
| Horloge de compensation | c0 |
| areset | désactivé |
| locked | activé |
| Sortie c0 | 0.115200 MHz |
| Multiplication / division | 36 / 15625 |
| Phase | 0° |
| Duty cycle | 50 % |
| c1 à c4 | désactivées |

Conserver les réglages par défaut de bande passante ; pas de commutation ni de reconfiguration.

![Figure 1 — Configuration générale de l'ALTPLL.](images/01-altpll-general.png)

*Figure 1 — Configuration générale de l'ALTPLL.*

 Vérifier le message Able to implement the requested PLL et la fréquence réelle proposée. La configuration a été acceptée. Ne pas confondre 115,2 kHz avec 115 200 kHz.

![Figure 2 — Paramétrage de la sortie c0.](images/02-altpll-output.png)

*Figure 2 — Paramétrage de la sortie c0.*



![Figure 3 — Configuration acceptée par MegaWizard.](images/03-altpll-output-validated.png)

*Figure 3 — Configuration acceptée par MegaWizard.*


Dans la page EDA, bibliothèque altera_mf ; laisser décochée la génération de netlist pour synthèse tierce.

![Figure 4 — Réglages EDA.](images/04-altpll-eda.png)

*Figure 4 — Réglages EDA.*

 Dans Summary, générer les sources VHDL, le symbole .bsf et le fichier .cmp ; .ppf et .qip sont également produits. Terminer avec Finish.

![Figure 5 — Fichiers à générer.](images/05-altpll-summary.png)

*Figure 5 — Fichiers à générer.*



## 3. Câbler et compiler
Insérer le symbole pll_clk depuis les symboles du projet. Ajouter une entrée clk et deux sorties clock et locked. Relier clk à inclk0, c0 à clock et locked à locked. Aucun reset externe dans cette configuration.

```text
             +-----------+
clk -------->| inclk0 c0 |------> clock
             |           |
             |    locked |------> locked
             +-----------+
                pll_clk
```

![Figure 6 — Schéma BDF corrigé.](images/06-bdf.png)

*Figure 6 — Schéma BDF corrigé.*



Processing → Start Compilation. Compilation complète confirmée sur le projet de référence ; une PLL et trois broches. Les fichiers .qpf, .qsf, .bdf, .qip et sources IP sont à conserver. Les affectations physiques des broches et les essais sur carte ne sont pas encore validés.

![Figure 7 — Rapport de compilation.](images/07-compilation.png)

*Figure 7 — Rapport de compilation.*



## 4. Préparer ModelSim
Tools → Options → EDA Tool Options : chemin absolu vers modelsim_ase/bin.
Assignments → Settings → EDA Tool Settings → Simulation : ModelSim-Altera, Verilog HDL, 1 ps, répertoire simulation/modelsim, NativeLink None. Les autres options de génération automatique sont laissées désactivées.

![Figure 8 — Configuration ModelSim dans Quartus.](images/08-modelsim-settings.png)

*Figure 8 — Configuration ModelSim dans Quartus.*


Tools → Run Simulation Tool → RTL Simulation. En cas d'échec graphique, voir le guide Ubuntu. Le lancement de ModelSim ne signifie pas que le circuit est chargé.

## 5. Simuler l'IP seule
Dans Transcript, `vdir -lib work` permet de vérifier les unités compilées. NativeLink a compilé ENTITY pll_clk et MODULE pll_clk_altpll.
Simulate → Start Simulation → Design → work → sélectionner l'entité VHDL pll_clk, pas le module interne pll_clk_altpll. Le chargement direct de ce dernier sans bibliothèques appropriées a produit vsim-3033 (fiftyfivenm_pll introuvable).
Sélectionner inclk0, c0 et locked dans Objects, clic droit Add to Wave. Clic droit sur inclk0 → Clock : période 20 ns, duty cycle 50 %, valeur initiale 0. Ne pas forcer les sorties.
Équivalent console après chargement :
```tcl
add wave *
force -freeze sim:/pll_clk/inclk0 0 0ns, 1 10ns -repeat 20ns
run 100 us
```
Zoom Full, puis zoomer sur quelques périodes de c0. Prolonger si nécessaire avec run 1 ms. Vérifier locked = 1 et deux fronts montants successifs espacés d'environ 8,68 µs.

![Figure 9 — Simulation fonctionnelle de l'IP.](images/09-ip-wave.png)

*Figure 9 — Simulation fonctionnelle de l'IP.*



## 6. Simuler le schéma complet
NativeLink n'a pas compilé le BDF principal lors de l'essai, même après génération de la netlist EDA. Solution validée : ouvrir pll_test.bdf dans Quartus, File → Create/Update → Create HDL Design File for Current File, choisir Verilog HDL. Le fichier pll_test.v obtenu est réservé à la simulation ; ne pas l'ajouter aux sources de synthèse en plus du BDF.
Dans ModelSim, après compilation des IP par NativeLink, compiler ce fichier avec vlog -work work suivi de son chemin absolu. Exemple si le répertoire courant est simulation/modelsim :
```tcl
vlog -work work ../../pll_test.v
vdir -lib work
vsim -L altera_mf_ver -L fiftyfivenm_ver work.pll_test
add wave *
force -freeze sim:/pll_test/clk 0 0ns, 1 10ns -repeat 20ns
run 100 us
```
Adapter le chemin au répertoire courant (commande pwd). Les bibliothèques Intel doivent être disponibles dans ModelSim. On peut aussi charger work.pll_test depuis Simulate → Start Simulation après compilation, avec les bibliothèques nécessaires.
Dans Objects, vérifier clk, clock, locked. Pour repartir de zéro, utiliser Restart puis appliquer le stimulus avant Run. Dans Wave, ajouter un deuxième curseur et mesurer entre deux fronts montants consécutifs ; mesurer également la durée haute. La procédure console est regroupée dans [sim_pll.do](sim_pll.do), à exécuter après NativeLink ; ce script regroupé reste à tester.

![Figure 10 — Simulation fonctionnelle du schéma complet.](images/10-bdf-wave.png)

*Figure 10 — Simulation fonctionnelle du schéma complet.*



## 7. Résultats du 1 décembre 2026
| Critère | Théorie | Observation |
|---|---|---|
| Fréquence d'entrée | 50 MHz | stimulus configuré à 20 ns |
| Période de sortie | 8,680556 µs | environ 8,68 µs |
| Fréquence de sortie | 115,2 kHz | environ 115,2 kHz |
| Durée haute | 4,340278 µs | environ 4,34 µs |
| Rapport cyclique | 50 % | environ 50 % |
| locked | 1 en régime établi | 1 |

Les deux simulations (IP seule et schéma complet) ont été validées par observation des chronogrammes. Les valeurs observées sont des estimations graphiques, pas des mesures précises aux curseurs. Sur la capture du schéma complet, le stimulus débute vers 100 µs et la simulation atteint 200 µs ; ce décalage n'affecte pas la période en régime établi. Le temps de verrouillage n'a pas été mesuré.

## 8. Gestion des fichiers
Le BDF est la référence pédagogique. Régénérer pll_test.v après chaque modification du schéma. Ne pas versionner simulation/modelsim, db, incremental_db, output_files ou greybox_tmp. Conserver les scripts pédagogiques hors du répertoire généré.

Le projet corrigé est fourni pour comparaison après réalisation personnelle. Les fichiers générés Intel restent soumis à leurs notices de licence ; vérifier les droits de redistribution avant publication publique.

## Suivi
- [x] Projet et cible créés
- [x] Configuration IP acceptée
- [x] Symbole et sources générés
- [x] Compilation complète
- [x] Simulation fonctionnelle IP et BDF
- [ ] Mesure précise aux curseurs
- [ ] Essai du script regroupé
- [ ] Affectations de broches et essai carte

La solution de secours par diviseur entier 434 (115 207,37 Hz, +0,0064 %) n'est pas nécessaire ici et n'a pas été mise en œuvre.
