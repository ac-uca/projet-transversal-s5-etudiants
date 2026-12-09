# S07-E04 — Séquenceur modulo 10

Réutiliser les IP du compteur et du décodeur dans un projet autonome sequencer_test, cible MAX 10 10M50DAF484C7G. Copier leurs fichiers VHDL, BSF, CMP et QIP et ajouter les QIP au projet.

Réaliser un séquenceur commandé par run : lorsque run vaut 0, revenir à zéro au prochain front montant ; lorsque run vaut 1, parcourir les états 0 à 9 cycliquement. Utiliser la remise à zéro synchrone du compteur et des portes logiques.

Exposer clock et run en entrée, cnt[3..0], sclr et state_0 à state_15 en sortie. Compiler puis simuler avec une horloge de période 100 ns. Initialiser, observer au moins deux séquences, arrêter en cours de comptage puis redémarrer. Vérifier la durée de l'état 9, l'absence des états 10 à 15 après initialisation et expliquer le délai entre arrêt et retour à zéro.

Fournir le BDF, le rapport de compilation et les chronogrammes annotés. La PLL est testée séparément dans S07-E01.

## Simulation graphique VWF

Configurer ModelSim-Altera et activer les deux options de génération de netlist fonctionnelle et de script gate-level comme dans le [TP PLL](../01_pll/README.md). Compiler le projet. Copier [sequencer_test.vwf](sequencer_test.vwf) dans le dossier du projet et suivre le [guide VWF](../../SIMULATION_VWF.md).

| Paramètre | Valeur |
|---|---|
| Durée | 3600 ns |
| Grille | 25 ns |
| clock | 100 ns, rapport cyclique 50 %, niveau initial bas |
| run | 0 de 0 à 200 ns ; 1 de 200 à 2725 ns ; 0 de 2725 à 2925 ns ; 1 ensuite |
| Sorties | X avant simulation |

Ouvrir le VWF, afficher cnt en décimal non signé et sélectionner Simulation → Run Functional Simulation. Observer deux cycles complets, puis l'arrêt et le redémarrage. Annoter les fronts de remise à zéro et expliquer leur relation avec sclr. Dans une copie du VWF, déplacer la désactivation de run de 2725 à 2700 ns et comparer les résultats.

