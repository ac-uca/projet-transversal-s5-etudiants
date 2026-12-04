# S08-E01 — Cellule SAR élémentaire

## Objectifs
Comprendre la différence entre le bit d'essai appliqué au DAC et le bit mémorisé dans le SAR, la rétroaction et la remise à zéro synchrone.

## Travail demandé
Créer un projet `sar_cell_test` pour le MAX 10 10M50DAF484C7G. Réaliser la cellule du bit de poids fort à l'aide d'un multiplexeur LPM_MUX à deux entrées d'un bit sans pipeline, d'une bascule LPM_FF de type D et de largeur 1, et d'une porte OU. Utiliser le symbole générique LPM_FF de la bibliothèque de symboles et configurer ses ports dans Symbol Properties. Ne conserver que les ports nécessaires.

Entrées : `clock`, `sar_sclr`, `state_2`, `vcomp`. Sorties : `sar_in`, `sar_out`, `dac_7`. Réaliser le câblage à partir du principe étudié en cours, compiler et simuler le schéma complet.

## Validation
- Initialiser le registre et tester les deux décisions du comparateur avec une horloge de période 100 ns.
- Vérifier le forçage du bit DAC pendant l'essai et la mémorisation au front montant.
- Modifier le comparateur hors essai et vérifier le maintien du bit.
- Activer sar_sclr entre deux fronts lorsque le bit mémorisé vaut 1 ; vérifier la remise à zéro et le maintien après relâchement.

## Questions
- Pourquoi distinguer sar_in, sar_out et dac_7 ?
- Pourquoi utiliser une rétroaction ?
- À quel instant la décision est-elle mémorisée ?
- La remise à zéro agit-elle immédiatement ?

Fournir le BDF, le rapport de compilation et les chronogrammes annotés. Pour la prise en main des outils, consulter [le TP PLL](../../seance_07/01_pll/README.md).

## Simulation graphique

Suivre le [guide VWF](../../SIMULATION_VWF.md). Télécharger le [fichier de stimuli sar_cell_test.vwf](sar_cell_test.vwf), le copier dans le dossier du projet compilé et l'ouvrir dans Quartus. Choisir Simulation → Run Functional Simulation.

Durée : 1500 ns ; grille : 25 ns ; horloge : période 100 ns, rapport cyclique 50 %, premier front montant à 50 ns.

| Entrée | Intervalles à 1 (ns) |
|---|---|
| sar_sclr | 0–200 ; 1025–1225 |
| state_2 | 200–300 ; 500–600 ; 800–900 |
| vcomp | 200–300 ; 600–1500 |

Les autres intervalles valent 0. Les sorties sont initialement X. Prévoir les sorties avant de lancer la simulation, puis annoter les chronogrammes. Dans une copie du VWF, modifier vcomp sur l'intervalle 500–600 ns et expliquer l'effet sur la décision mémorisée.

