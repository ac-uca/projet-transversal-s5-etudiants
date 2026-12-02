# S07-E02 — Compteur synchrone 4 bits

## Objectifs
Comprendre le comptage binaire, le débordement et la remise à zéro synchrone.

## Travail demandé
Créer un projet counter_test pour le MAX 10 10M50DAF484C7G. À l'aide de LPM_COUNTER, réaliser un compteur binaire croissant sur quatre bits, sans activation supplémentaire, avec remise à zéro synchrone active à 1. Le schéma comporte les entrées clock et sclr et la sortie cnt[3..0]. Utiliser un bus pour la sortie. Compiler puis simuler le schéma complet avec une horloge de période 100 ns.

## Validation
- Initialiser le compteur et observer un cycle complet de comptage, y compris le débordement.
- Activer sclr entre deux fronts montants alors que le compteur est non nul. Observer le moment de la remise à zéro.
- Désactiver sclr et vérifier la reprise du comptage.

## Questions
Combien d'états le compteur possède-t-il ? Quelle est la durée d'un cycle complet ? Quelle différence existe entre une remise à zéro synchrone et asynchrone ? Comment limiter ultérieurement le comptage à dix états ?

Fournir le schéma, le rapport de compilation et deux chronogrammes annotés. Pour la prise en main des outils, consulter [le TP PLL](../01_pll/README.md).
