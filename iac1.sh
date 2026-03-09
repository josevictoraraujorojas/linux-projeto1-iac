#!/bin/bash

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

useradd -m -s /bin/bash -c "Carlos Santos" -G GRP_ADM -p $(openssl passwd -6 senha123) carlos
useradd -m -s /bin/bash -c "Maria Santos" -G GRP_ADM -p $(openssl passwd -6 senha123) maria
useradd -m -s /bin/bash -c "Joao Santos" -G GRP_ADM -p $(openssl passwd -6 senha123)  joao

useradd -m -s /bin/bash -c "Debora Santos" -G GRP_VEN -p $(openssl passwd -6 senha123) debora
useradd -m -s /bin/bash -c "Sebastiana Santos" -G GRP_VEN -p $(openssl passwd -6 senha123) sebastiana
useradd -m -s /bin/bash -c "Roberto Santos" -G GRP_VEN -p $(openssl passwd -6 senha123) roberto

useradd -m -s /bin/bash -c "Josefina Santos" -G GRP_SEC -p $(openssl passwd -6 senha123) josefina
useradd -m -s /bin/bash -c "Amanda Santos" -G GRP_SEC -p $(openssl passwd -6 senha123) amanda
useradd -m -s /bin/bash -c "Rogerio Santos" -G GRP_SEC -p $(openssl passwd -6 senha123) rogerio

chown root:root /publico
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
