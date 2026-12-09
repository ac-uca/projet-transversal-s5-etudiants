# S08-E02 — Registre SAR 8 bits

## Objectifs
Généraliser la cellule SAR élémentaire à huit bits, distinguer le code d'essai du DAC du résultat mémorisé et valider deux conversions successives.

## 1. Création du projet
Créer le projet `sar_8bits_test` dans un dossier distinct, avec la cible MAX 10 `10M50DAF484C7G`. Créer et enregistrer le BDF du même nom. Réutiliser le multiplexeur de l'exercice précédent : copier les fichiers `mux_2to1.vhd`, `mux_2to1.qip`, `mux_2to1.bsf` et `mux_2to1.cmp` depuis le projet de la cellule. Ajouter le QIP via Project → Add/Remove Files in Project. Aucun fichier PPF n'est nécessaire.

## 2. Réalisation du schéma
Insérer huit multiplexeurs mux_2to1, huit OR2 et un symbole générique LPM_FF. Dans Symbol Properties → Parameter, fixer LPM_WIDTH à 8 et LPM_FFTYPE à "DFF", laisser AVALUE et SVALUE vides. Dans Ports, conserver clock, data, q et sclr ; marquer les autres Unused.

Disposer les multiplexeurs à gauche, le registre au centre et les portes OU à droite, du bit 7 au bit 0. Utiliser des fils nommés (Orthogonal Node Tool) et des bus (Orthogonal Bus Tool). Reprendre le principe de la cellule élémentaire pour chaque bit, en associant state_2 au bit 7, puis les états successifs jusqu'à state_9 pour le bit 0. Vérifier les indices après chaque duplication.

| Entrées | Sorties |
|---|---|
| clock, sar_sclr, vcomp | sar_in[7..0] |
| state_2 à state_9 | sar_out[7..0], dac[7..0] |

Les trois sorties sont des bus de huit bits. Exposer sar_in pour l'observation en simulation. Compiler le projet.

## 3. Simulation graphique
Suivre le [guide VWF](../../SIMULATION_VWF.md). Configurer ModelSim-Altera, Verilog HDL, 1 ps, dossier simulation/modelsim, NativeLink None. Dans More EDA Netlist Writer Settings, activer Generate functional simulation netlist et Generate third-party EDA tool command script for gate-level simulation. Relancer la compilation complète.

Télécharger [sar_8bits_test.vwf](sar_8bits_test.vwf), le placer dans le dossier du projet et l'ouvrir dans Quartus. Durée 2000 ns, grille 25 ns, horloge de période 100 ns, premier front montant à 50 ns. Les sorties sont initialement X.

| Entrée | Intervalles à 1 (ns) |
|---|---|
| sar_sclr | 0–100 ; 925–1025 |
| state_2 | 100–200 ; 1100–1200 |
| state_3 | 200–300 ; 1200–1300 |
| state_4 | 300–400 ; 1300–1400 |
| state_5 | 400–500 ; 1400–1500 |
| state_6 | 500–600 ; 1500–1600 |
| state_7 | 600–700 ; 1600–1700 |
| state_8 | 700–800 ; 1700–1800 |
| state_9 | 800–900 ; 1800–1900 |
| vcomp | 100–200 ; 300–500 ; 600–800 ; 1200–1300 ; 1400–1500 ; 1600–1700 ; 1800–1900 |

Les autres intervalles valent 0. Prévoir les codes d'essai et les décisions mémorisées avant de lancer Simulation → Run Functional Simulation. Afficher les bus en décimal non signé et développer les bits si nécessaire.

## 4. Validation et questions
- Relever les huit codes d'essai et les huit valeurs mémorisées pour chaque conversion.
- Expliquer la différence entre sar_in, sar_out et dac pendant un essai rejeté.
- Identifier le front de remise à zéro après 925 ns et expliquer pourquoi le registre ne change pas immédiatement.
- Dans une copie du VWF, modifier vcomp sur 800–900 ns, prévoir puis vérifier l'effet sur le résultat final.
- Fournir le BDF, le Flow Summary et les chronogrammes annotés.
