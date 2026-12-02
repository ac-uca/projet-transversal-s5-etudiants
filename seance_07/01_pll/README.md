# S07-E01 — Génération de l'horloge par PLL

## Objectifs
Prendre en main Quartus, créer une IP, réaliser un schéma et simuler une horloge sous ModelSim.

## Énoncé
À partir d'une référence de 50 MHz, produire une horloge de 115,2 kHz, de rapport cyclique 50 %, phase 0°. Observer le verrouillage.

## Travail demandé
1. Calculer les périodes d'entrée et de sortie et le rapport des fréquences.
2. File → New Project Wizard : créer pll_test, famille MAX 10, composant 10M50DAF484C7G. Créer un Block Diagram/Schematic File nommé pll_test.bdf.
3. Dans IP Catalog, rechercher ALTPLL. Créer pll_clk en VHDL. Renseigner la référence et la fréquence de sortie demandées, choisir Normal, activer locked et désactiver le reset externe. Vérifier que l'assistant accepte les paramètres. Générer les sources et le symbole .bsf.
4. Insérer le symbole dans le BDF. Créer les ports clk (entrée), clock et locked (sorties). Identifier les connexions nécessaires et réaliser le câblage.
5. Processing → Start Compilation. Relever les erreurs éventuelles et le nombre de PLL utilisées.

## Simulation guidée
Configurer ModelSim-Altera dans Assignments → Settings → EDA Tool Settings → Simulation (Verilog HDL, 1 ps). Lancer Tools → Run Simulation Tool → RTL Simulation.
Dans ModelSim, Simulate → Start Simulation, sélectionner l'entité VHDL pll_clk dans work, puis ajouter les ports dans Wave. Clic droit sur l'entrée de référence → Clock ; choisir la période calculée, rapport cyclique 50 %, valeur initiale 0. Simuler 100 µs, prolonger si nécessaire.

Si le BDF principal n'apparaît pas dans work, ouvrir le BDF dans Quartus, File → Create/Update → Create HDL Design File for Current File, choisir Verilog HDL. Compiler le fichier généré dans ModelSim avec vlog -work work suivi de son chemin. Charger work.pll_test avec les bibliothèques altera_mf_ver et fiftyfivenm_ver (option -L de vsim). Le BDF reste la source de synthèse : ne pas ajouter le Verilog généré aux sources Quartus.

Simuler ensuite le circuit complet avec le même stimulus. Ne forcer que l'entrée. Utiliser Zoom Full et les curseurs pour mesurer les périodes et la durée haute.

## Questions et compte rendu
- Quelle fréquence réelle Quartus propose-t-il ? Quel rapport multiplication/division utilise-t-il ?
- Que signifie locked ? Pourquoi faut-il attendre le verrouillage ?
- Comparer les périodes mesurées aux calculs et déterminer le rapport cyclique.
- Pourquoi la période de sortie correspond-elle à la durée d'un bit UART à 115200 bauds ?

Fournir le BDF réalisé, les paramètres IP, les résultats de compilation et un chronogramme annoté. La simulation ne constitue pas un essai sur carte.

En cas de difficulté logicielle, voir [le guide Ubuntu](../../INSTALL_UBUNTU_20_04.md).
