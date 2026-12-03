# S07-E04 — Séquenceur modulo 10

Réutiliser les IP du compteur et du décodeur dans un projet autonome sequencer_test, cible MAX 10 10M50DAF484C7G. Copier leurs fichiers VHDL, BSF, CMP et QIP et ajouter les QIP au projet.

Réaliser un séquenceur commandé par run : lorsque run vaut 0, revenir à zéro au prochain front montant ; lorsque run vaut 1, parcourir les états 0 à 9 cycliquement. Utiliser la remise à zéro synchrone du compteur et des portes logiques.

Exposer clock et run en entrée, cnt[3..0], sclr et state_0 à state_15 en sortie. Compiler puis simuler avec une horloge de période 100 ns. Initialiser, observer au moins deux séquences, arrêter en cours de comptage puis redémarrer. Vérifier la durée de l'état 9, l'absence des états 10 à 15 après initialisation et expliquer le délai entre arrêt et retour à zéro.

Fournir le BDF, le rapport de compilation et les chronogrammes annotés. La PLL est testée séparément dans S07-E01.
