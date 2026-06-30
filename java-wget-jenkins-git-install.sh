#!/bin/bash

echo "Updating system..."
sudo dnf update -y

echo "Installing Java 21..."
sudo dnf install java-21-openjdk-devel -y

echo "Setting JAVA_HOME..."
echo 'export JAVA_HOME=/usr/lib/jvm/java-21-openjdk' | sudo tee -a /etc/profile
echo 'export PATH=$JAVA_HOME/bin:$PATH' | sudo tee -a /etc/profile
source /etc/profile

echo "Installing Git..."
sudo dnf install git -y

echo "Installing wget..."
sudo dnf install wget -y

echo "Adding Jenkins repository..."
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo

echo "Importing Jenkins key..."
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

echo "Installing Jenkins..."
sudo dnf install jenkins -y

echo "Starting Jenkins service..."
sudo systemctl start jenkins
sudo systemctl enable jenkins

echo "Checking Jenkins status..."
sudo systemctl status jenkins

echo "Jenkins installation completed!"
echo "Access Jenkins at: http://YOUR_PUBLIC_IP:8080"
echo "Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword