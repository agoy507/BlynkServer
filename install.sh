#!/bin/bash
# Install Blynk legacy local server 0.41.16 di PC B (Oracle)
exec > /home/opc/blynk/install.log 2>&1
set -x
sudo -n dnf install -y java-11-openjdk-headless
java -version
mkdir -p /home/opc/blynk/data
cd /home/opc/blynk
wget "https://github.com/Peterkn2001/blynk-server/releases/download/v0.41.16/server-0.41.16-java8.jar" -O server-0.41.16-java8.jar
ls -la /home/opc/blynk/
echo INSTALL_DONE
