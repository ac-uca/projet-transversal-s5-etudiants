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

## Simulation graphique

Configurer ModelSim-Altera et les deux options de génération de netlist fonctionnelle et de script gate-level comme dans le [TP PLL](../01_pll/README.md). Compiler le projet. Copier [counter_test.vwf](counter_test.vwf) dans le dossier du projet et suivre le [guide VWF](../../SIMULATION_VWF.md).

| Paramètre | Valeur |
|---|---|
| Durée | 3000 ns |
| Grille | 25 ns |
| clock | Période 100 ns, rapport cyclique 50 %, niveau initial haut |
| sclr | 1 de 0 à 225 ns et de 2325 à 2525 ns ; 0 ailleurs |
| cnt | X avant simulation |

Choisir Radix → Unsigned pour le bus cnt, puis Simulation → Run Functional Simulation. Observer le cycle complet et zoomer autour de la seconde remise à zéro. Prévoir les résultats avant la simulation. Dans une copie du VWF, déplacer le début de la seconde impulsion de sclr de 2325 à 2350 ns et expliquer l'effet sur le comptage.

