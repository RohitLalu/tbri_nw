sudo apt install -y python3 python3-pip python3-venv

sudo apt install -y default-jdk ant

sudo apt install -y gcc-arm-none-eabi gdb-multiarch

sudo apt install -y libncurses5-dev libncursesw5-dev

cd
cd ~/tbri_nw
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install pandas matplotlib seaborn numpy scipy
pip install jupyter
pip list

#contiki install
cd
cd ~/tbri_nw
git clone https://github.com/contiki-ng/contiki-ng.git
cd contiki_ng
git submodule update --init --recursive
ls -la

#cooja build
cd ~/tbri_nw/contiki-ng/tools/cooja
ant jar

#testing contiki
cd ~/tbri_nw/contiki-ng/examples/hello-world
make TARGET=native
./hello-world.native
make clean
