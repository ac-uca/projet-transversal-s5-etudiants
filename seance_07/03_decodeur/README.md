# S07-E03 — Décodeur 4 vers 16

## Objectifs
Comprendre le décodage one-hot et distinguer un circuit combinatoire d'un circuit séquentiel.

## Travail demandé
Créer un projet `decoder_test` pour le MAX 10 10M50DAF484C7G. Réaliser avec LPM_DECODE un décodeur combinatoire à quatre bits d'entrée, seize sorties actives à 1, sans validation ni pipeline. Nommer le bus d'entrée `cnt[3..0]` et les sorties individuelles `state_0` à `state_15`. Compiler le schéma et simuler le circuit complet.

## Validation
Appliquer successivement les seize valeurs d'entrée, chacune pendant 100 ns. Vérifier la correspondance entre le numéro d'entrée et la sortie active ainsi que l'exclusivité des sorties. Observer particulièrement l'état 9.

## Questions
- Pourquoi le décodeur ne nécessite-t-il pas d'horloge ?
- Combien de sorties sont actives pour une entrée binaire valide ?
- Quel serait l'effet d'un registre de sortie sur le futur séquenceur ?
- Comment utiliser l'état 9 pour limiter le compteur à dix états ?

Fournir le schéma, le rapport de compilation et un chronogramme complet annoté. Pour la prise en main des outils, consulter [le TP PLL](../01_pll/README.md).
