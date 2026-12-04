# S07-E01 — Génération de l'horloge

## Objectifs pédagogiques
Produire clock à 115 200 Hz à partir de clk à 50 MHz pour le convertisseur SAR. La PLL multiplie la fréquence par 36/15625. La période de sortie vaut 8,680556 µs, avec un rapport cyclique de 50 %. L'horloge servira au séquenceur et à la transmission série.

## Prérequis
Notions d'horloge, fréquence et période ; Quartus et ModelSim opérationnels.

## Énoncé et travail demandé
Créer un projet de génération d'horloge, configurer une PLL, câbler ses ports, compiler puis simuler le circuit complet. Observer le verrouillage.

## Critères de validation
Configuration acceptée, compilation sans erreur, période proche de 8,68 µs, rapport cyclique proche de 50 % et locked à 1 en régime établi.

## Réalisation pas à pas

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

Processing → Start Compilation. Le rapport de compilation du projet de référence indique une PLL et trois broches.

![Figure 7 — Rapport de compilation.](images/07-compilation.png)

*Figure 7 — Rapport de compilation.*

## 4. Configurer la simulation fonctionnelle

Dans Tools → Options → EDA Tool Options, configurer le chemin local vers modelsim_ase/bin. Dans Assignments → Settings → EDA Tool Settings → Simulation, choisir ModelSim-Altera, Verilog HDL, 1 ps, simulation/modelsim et NativeLink None.

![Figure 8 — Configuration ModelSim](images/08-modelsim-settings.png)

*Figure 8 — Configuration ModelSim dans Quartus.*

Dans More EDA Netlist Writer Settings, activer Generate functional simulation netlist et Generate third-party EDA tool command script for gate-level simulation. Compiler complètement.

## 5. Simuler avec VWF

Suivre le [guide graphique](../../SIMULATION_VWF.md). Copier [pll_test.vwf](pll_test.vwf) dans le dossier du projet et l'ouvrir avec File → Open.

| Paramètre | Valeur |
|---|---|
| Durée | 100 µs |
| Grille | 10 ns |
| clk | Période 20 ns, rapport cyclique 50 %, premier front montant 10 ns |
| clock, locked | X avant simulation |

Choisir Simulation → Run Functional Simulation. Observer locked et mesurer la période et la durée haute de clock après verrouillage. L'entrée clk paraît très dense à cette échelle : zoomer pour observer ses périodes.

## 6. Résultats

| Grandeur | Valeur attendue |
|---|---|
| Fréquence de sortie | 115,2 kHz |
| Période | 8,680556 µs |
| Durée haute | 4,340278 µs |
| Rapport cyclique | 50 % |
| locked | 1 en régime établi |

Les observations graphiques confirment ces valeurs approximatives. La simulation fonctionnelle ne valide pas les délais physiques ni le fonctionnement sur carte.

![Figure 9 — Simulation fonctionnelle VWF](images/11-vwf-result.png)

*Figure 9 — Chronogramme de la PLL obtenu avec le Waveform Editor.*
