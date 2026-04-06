sudo apt update

# Afterward, install the following packages to allow apt use packages over HTTPS:
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

# Next, add the GPG key for the official Docker repository to the server:
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# Once the GPG key is added, include the official Docker repository in the server's apt sources list
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Finally, update apt once again and install the Docker Engine:
sudo apt update
sudo apt install -y docker-ce

# Once the relevant packages are installed, you check the status of the docker service using the command below
sudo systemctl enable docker
sudo systemctl start docker

# Add the ubuntu user to the docker group so docker commands can be run without sudo
sudo usermod -aG docker ubuntu
