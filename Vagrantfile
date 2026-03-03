# -*- mode: ruby -*-
# vi: set ft=ruby :
# Parcial Servicios Telematicos - Santiago Gomez

Vagrant.configure("2") do |config|

  config.vm.box = "ubuntu/jammy64"
  config.vm.box_check_update = false

  config.vm.define "maestro" do |maestro|
    maestro.vm.hostname = "maestro"
    maestro.vm.network "private_network", ip: "192.168.56.10"
    maestro.vm.provider "virtualbox" do |vb|
      vb.name   = "DNS-Maestro"
      vb.memory = 512
      vb.cpus   = 1
    end
    maestro.vm.provision "shell", inline: <<-SHELL
      apt-get update -qq
      apt-get install -y bind9 bind9utils bind9-doc dnsutils
      echo "==> BIND9 instalado en MAESTRO"
    SHELL
  end

  config.vm.define "esclavo" do |esclavo|
    esclavo.vm.hostname = "esclavo"
    esclavo.vm.network "private_network", ip: "192.168.56.11"
    esclavo.vm.provider "virtualbox" do |vb|
      vb.name   = "DNS-Esclavo"
      vb.memory = 512
      vb.cpus   = 1
    end
    esclavo.vm.provision "shell", inline: <<-SHELL
      apt-get update -qq
      apt-get install -y bind9 bind9utils dnsutils
      echo "==> BIND9 instalado en ESCLAVO"
    SHELL
  end

  config.vm.define "web" do |web|
    web.vm.hostname = "web"
    web.vm.network "private_network", ip: "192.168.56.20"
    web.vm.provider "virtualbox" do |vb|
      vb.name   = "Web-Apache"
      vb.memory = 1024
      vb.cpus   = 1
    end
    web.vm.provision "shell", inline: <<-SHELL
      apt-get update -qq
      apt-get install -y apache2 bind9 bind9utils dnsutils curl wget
      echo "==> Apache y BIND9 instalados en WEB"
    SHELL
  end

end