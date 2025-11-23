#!/usr/bin/env bash

echo "Installing Apache and setting it up..."

# Corrigir repositórios do CentOS 7 (migrados para vault)
sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-*
sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*

# Instalar Apache
yum clean all
yum install -y httpd

# Configurar diretório e arquivos
mkdir -p /var/www/html/
cp -r /vagrant/html/* /var/www/html/

# Iniciar Apache
systemctl enable httpd
systemctl start httpd