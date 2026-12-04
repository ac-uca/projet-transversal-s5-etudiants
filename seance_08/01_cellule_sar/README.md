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

## Simulation fonctionnelle sous ModelSim
Configurer Assignments → Settings → EDA Tool Settings → Simulation : ModelSim-Altera, Verilog HDL, 1 ps, dossier simulation/modelsim, NativeLink None. Dans More EDA Netlist Writer Settings, activer Generate functional simulation netlist et Generate third-party EDA tool command script for gate-level simulation.

Compiler complètement puis lancer Tools → Run Simulation Tool → Gate Level Simulation. NativeLink compile le fichier sar_cell_test.vo. Dans Transcript, charger le circuit :

```tcl
vsim -L fiftyfivenm_ver -L altera_ver -L altera_mf_ver -L lpm_ver work.sar_cell_test
```

Dans Objects, sélectionner les sept ports utiles et les ajouter à Wave. Les avertissements concernant clk_dft des blocs ADC internes du MAX 10 ont été observés sans empêcher la simulation. Vérifier l'absence d'erreur bloquante. Cette méthode utilise la netlist fonctionnelle du circuit synthétisé, sans modification manuelle du HDL ; elle ne valide pas les délais physiques.

Construire les stimuli correspondant aux tests de validation ci-dessus et justifier les transitions observées.
