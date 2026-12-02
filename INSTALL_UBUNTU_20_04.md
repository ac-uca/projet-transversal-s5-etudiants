# Configuration des outils sous Ubuntu 20.04

Environnement de référence : Quartus Prime Lite 18.1 et ModelSim 10.5b. Les outils doivent déjà être installés.

## Quartus
Dans Tools → Options → EDA Tool Options, renseigner le chemin absolu vers modelsim_ase/bin. Si MegaWizard se bloque, redimensionner sa fenêtre avant de modifier les champs.

## ModelSim
Tester dans un terminal :
```bash
~/intelFPGA_lite/18.1/modelsim_ase/bin/vsim
~/intelFPGA_lite/18.1/modelsim_ase/bin/vsim -c
```
Si seul le mode console fonctionne, demander assistance avant de modifier l'installation. Une incompatibilité de bibliothèques anciennes peut nécessiter une correction locale. Ne pas remplacer les bibliothèques système.

Sur une installation personnelle présentant le problème InitializeINIFile / vlm process, la procédure suivante a fonctionné sur l'environnement de référence. Elle utilise une ancienne bibliothèque FreeType exclusivement pour ModelSim. Vérifier la provenance de l'archive et demander assistance en cas d'erreur.

```bash
sudo apt update
sudo apt install build-essential gcc-multilib g++-multilib
mkdir -p ~/Downloads/modelsim-fix
cd ~/Downloads/modelsim-fix
wget -O freetype-2.4.12.tar.bz2 https://downloads.sourceforge.net/project/freetype/freetype2/2.4.12/freetype-2.4.12.tar.bz2
bzip2 -t freetype-2.4.12.tar.bz2
tar -xjf freetype-2.4.12.tar.bz2
cd freetype-2.4.12
./configure --build=i686-pc-linux-gnu CFLAGS="-m32" CXXFLAGS="-m32" LDFLAGS="-m32"
make -j$(nproc)
file -L objs/.libs/libfreetype.so.6
```
Le résultat doit être ELF 32-bit Intel 80386. Si le lien est indisponible, utiliser un miroir de confiance. Ne pas utiliser sudo make install.
```bash
MSIM="$HOME/intelFPGA_lite/18.1/modelsim_ase"
mkdir -p "$MSIM/lib32"
cp -a objs/.libs/libfreetype.so* "$MSIM/lib32/"
LD_LIBRARY_PATH="$MSIM/lib32" "$MSIM/bin/vsim"
```
Si le test réussit, sauvegarder vco avec cp -p vco vco.original depuis le répertoire ModelSim, puis ajouter après son shebang :
```sh
export LD_LIBRARY_PATH="$HOME/intelFPGA_lite/18.1/modelsim_ase/lib32"
```
Restaurer vco.original en cas de problème. Ne pas exporter globalement les bibliothèques Quartus dans ~/.bashrc : elles peuvent perturber les autres logiciels. Si un tel export existe, sauvegarder le fichier, commenter uniquement la ligne concernée, puis ouvrir un nouveau terminal. Pour éditer sans cet environnement : env -u LD_LIBRARY_PATH gedit ~/.bashrc.

Vérifier Quartus, ModelSim autonome et Tools → Run Simulation Tool → RTL Simulation.
