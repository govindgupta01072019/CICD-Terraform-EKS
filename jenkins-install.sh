#!/bin/bash

# Jenkins Installation Script
# Tested on Ubuntu 22.04 / 24.04

set -e

echo "Updating system packages..."
sudo apt update -y

echo "Installing Java (OpenJDK 21) and required packages..."
sudo apt install -y fontconfig openjdk-21-jre

echo "Checking Java version..."
java -version

echo "Creating keyrings directory if not exists..."
sudo mkdir -p /etc/apt/keyrings

echo "Downloading Jenkins GPG key..."
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

echo "Adding Jenkins repository..."
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | \
sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "Updating package list with Jenkins repo..."
sudo apt update -y

echo "Installing Jenkins..."
sudo apt install -y jenkins

echo "Starting Jenkins service..."
sudo systemctl start jenkins

echo "Enabling Jenkins on boot..."
sudo systemctl enable jenkins

echo "Checking Jenkins status..."
sudo systemctl status jenkins --no-pager

echo "--------------------------------------------------"
echo "Jenkins installation completed!"
echo "Access Jenkins at: http://YOUR_SERVER_IP:8080"
echo "Initial Admin Password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
echo "--------------------------------------------------"