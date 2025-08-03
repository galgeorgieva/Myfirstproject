#!/bin/bash

echo "=== Creating groups ==="
groupadd admins
groupadd developers


echo "=== Creating users ==="
useradd tosho -m -G admins
echo "toshko:Passw0rd!" | chpasswd

useradd nora -m -G developers
echo "nora:Passw0rd!" | chpasswd


echo "=== Creating folders ==="
mkdir -p /home/Myfirstproject/projects
mkdir -p /home/Myfirstproject/docs

echo "=== Permissions ==="
chown root:admins /home/Myfirstproject/projects
chmod 770 /home/Myfirstproject/projects

chown root:developers /home/Myfirstproject/docs
chmod 770 /home/shared/docs


echo "=== Move and delete file ==="
touch /home/Myfirtsproject/docs/file1.txt
mv /home/Myfirstproject/docs/file1.txt /home/Myfirstproject/projects/
rm -f /home/Myfirstproject/projects/file1.txt


echo "=== Tree instalation ==="
yum install -y tree

echo "Script is completed."
