# Alpine-mini-wsl
Minimal alpine based wsl for running containers locally. Can also be used for any server imitation.
The compressed folder already contains the scripts and are provided saperately for sole reason of convenience.

1. Run in cmd: wsl --install
2. If wsl installs ubuntu; run
	a. wsl --list
	b. wsl --unregister <linux_distro>
3. Download mini root fs x86_64 from alpine Linux
4. Run in cmd: mkdir C:\WSL\Alpine-min
5. Run in cmd:  wsl --import Alpine-min <target_location> <source_location>
	eg: wsl --import Alpine-min C:\WSL\Alpine-min C:\Users\devar\OneDrive\Documents\wsl
6. Run in cmd: wsl -d Alpine-min
	You are now in alpine wsl
7. Run in wsl: cd /home/setup
	chmod +x setUser.sh
	./setUser.sh
	exit
8. Run in cmd: wsl --shutdown
	wsl -d Alpine-min
9. Run in wsl: cd /home/setup
	chmod +x setDocker.sh
	./setDocker.sh

NOTE: too login directly as root use: wsl -d Alpine-min -u root