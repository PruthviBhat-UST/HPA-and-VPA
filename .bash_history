swapoff -a
sudo sed -i '/ swap / s/^\\(.\*\\)$/#\\1/g' /etc/fstab
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br\_netfilter
EOF

sudo modprobe overlay
sudo modprobe br\_netfilter
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip\_forward                 = 1
EOF

sudo sysctl --system
lsmod | grep br\_netfilter
lsmod | grep overlay
sysctl net.bridge.bridge-nf-call-iptables net.bridge.bridge-nf-call-ip6tables net.ipv4.ip\_forward
curl -LO https://github.com/containerd/containerd/releases/download/v1.7.14/containerd-1.7.14-linux-amd64.tar.gz
sudo tar Cxzvf /usr/local containerd-1.7.14-linux-amd64.tar.gz
curl -LO https://raw.githubusercontent.com/containerd/containerd/main/containerd.service
sudo mkdir -p /usr/local/lib/systemd/system/
sudo mv containerd.service /usr/local/lib/systemd/system/
sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml
sudo sed -i 's/SystemdCgroup \\= false/SystemdCgroup \\= true/g' /etc/containerd/config.toml
sudo systemctl daemon-reload
sudo systemctl enable --now containerd
systemctl status containerd
curl -LO https://github.com/opencontainers/runc/releases/download/v1.1.12/runc.amd6
sudo install -m 755 runc.amd64 /usr/local/sbin/runc
swapoff -a
sudo sed -i '/ swap / s/^\\(.\*\\)$/#\\1/g' /etc/fstab
cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br\_netfilter
EOF

sudo modprobe overlay
sudo modprobe br\_netfilter
# sysctl params required by setup, params persist across reboots
cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables  = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip\_forward                 = 1
EOF

# Apply sysctl params without reboot
sudo sysctl --system
# Verify that the br\_netfilter, overlay modules are loaded by running the following commands:
lsmod | grep br\_netfilter
lsmod | grep overlay
# Verify that the net.bridge.bridge-nf-call-iptables, net.bridge.bridge-nf-call-ip6tables, and net.ipv4.ip\_forward system variables are set to 1 in your sysctl config by running the following command:
sysctl net.bridge.bridge-nf-call-iptables net.bridge.bridge-nf-call-ip6tables net.ipv4.ip\_forward
curl -LO https://github.com/containerd/containerd/releases/download/v1.7.14/containerd-1.7.14-linux-amd64.tar.gz
sudo tar Cxzvf /usr/local containerd-1.7.14-linux-amd64.tar.gz
curl -LO https://raw.githubusercontent.com/containerd/containerd/main/containerd.service
sudo mkdir -p /usr/local/lib/systemd/system/
sudo mv containerd.service /usr/local/lib/systemd/system/
sudo mkdir -p /etc/containerd
containerd config default | sudo tee /etc/containerd/config.toml
sudo sed -i 's/SystemdCgroup \\= false/SystemdCgroup \\= true/g' /etc/containerd/config.toml
sudo systemctl daemon-reload
sudo systemctl enable --now containerd
# Check that containerd service is up and running
systemctl status containerd
curl -LO https://github.com/opencontainers/runc/releases/download/v1.1.12/runc.amd64
sudo install -m 755 runc.amd64 /usr/local/sbin/runc
curl -LO https://github.com/containernetworking/plugins/releases/download/v1.5.0/cni-plugins-linux-amd64-v1.5.0.tgz
sudo mkdir -p /opt/cni/bin
sudo tar Cxzvf /opt/cni/bin cni-plugins-linux-amd64-v1.5.0.tgz
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb \[signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet=1.29.6-1.1 kubeadm=1.29.6-1.1 kubectl=1.29.6-1.1 --allow-downgrades --allow-change-held-packages
sudo apt-mark hold kubelet kubeadm kubectl
kubeadm version
kubelet --version
kubectl version --client
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb \[signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet=1.29.6-1.1 kubeadm=1.29.6-1.1 kubectl=1.29.6-1.1 --allow-downgrades --allow-change-held-packages
sudo apt-mark hold kubelet kubeadm kubectl
kubeadm version
kubelet --version
kubectl version --client
sudo crictl config runtime-endpoint unix:///var/run/containerd/containerd.sock
sudo apt-get update
sudo apt-get install -y apt-transport-https ca-certificates curl gpg
curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.29/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg
echo 'deb \[signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.29/deb/ /' | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sudo apt-get install -y kubelet=1.29.6-1.1 kubeadm=1.29.6-1.1 kubectl=1.29.6-1.1 --allow-downgrades --allow-change-held-packages
sudo apt-mark hold kubelet kubeadm kubectl
kubeadm version
kubelet --version
kubectl version --client
sudo apt-get update
sudo su
nano clusterstart.sh
./clusterstart.sh
sudo ./clusterstart.sh
ls
sh clusterstart.sh
sudo rm /etc/apt/sources.list.d/kubernetes.list
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.34/deb/ /" | sudo tee /etc/apt/sources.list.d/kubernetes.list
sudo apt-get update
sh clusterstart.sh
sh clusterstart.sh 172.31.44.186
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/tigera-operator.yaml
curl https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/custom-resources.yaml -O
kubectl apply -f custom-resources.yaml
kubectl get node
kubectl get nodes -A
kubectl get pods -A
kubectl get nodes
kubectl get pods -A
kubectl get nodes -A
kubectl get pods -A
kubectl describe pod calico-node-fns7x -n calico-system
kubectl set env daemonset/calico-node -n kube-system IP_AUTODETECTION_METHOD=interface=eth0
sudo kubectl set env daemonset/calico-node -n kube-system IP_AUTODETECTION_METHOD=interface=eth0
kubectl get pods -A
ls
git clone https://github.com/rajcosiva/Three-tiee_student-Node.git
sudo su
ls
rm -rf Three-tiee_student-Node/
ls
cd HealthCareApp/
ls
cd HealthCareApp/
ls
docker ps
sudo su
exit
sudo su
ls
rm -rf static-nf
rm -rf static-nfspvc.yaml 
lls
ls
rm -rf static-nf.yaml 
rm task1.yaml 
rm -rf task1.yaml 
rm -rf task11.yaml 
rm -rf task11pv1.yaml 
rm -rf task11pv2.yaml 
rm -rf task2.yaml 
rm -rf task3.yaml 
rm -rf task5.yaml 
rm -rf task7.yaml 
rm -rf task8.yaml 
rm -rf task9.yaml 
rm -rf task8b.yaml 
cat custom-resources.yaml 
ls
git clone https://github.com/PruthviGBhat/UST_Tasks.git
ls
cd UST_Tasks/
ls
rm -rf Week1
rm -rf Week2
rm -rf Week3
cd Week4
ls
mv Cure-a-Byte/ ../../Cure-a-Byte
ls
cd ..
rm -rf Week4
ls
cd ..
ls
rm -rf UST_Tasks/
cd Cure-a-Byte/
ls
cd Cure-a-Byte/
ls
cat dockerstart.sh
docker login -u secretpower
ls
mv dockerstart.sh /k8s/dockerstart.sh
mv dockerstart.sh k8s/dockerstart.sh
ls
cd k8s
ls
mv dockerstart.sh ../
ls
cd ..
ls
sh dockerstart.sh
apt install docker.io
sudo apt install docker.io
sh dockerstart.sh
ls
cd services
ls
cd auth-service/
ls
docker build -t secretpower/auth-service:v1 .
sudo su
ls
ls -a
cd .kube
ls
cat config
ls
cd cache
ls
cd http
ls
cat 1c3bb26e4578a2748cc22e805c81bb9309857abe55eba2ec1c9dedc0acbe6cdf  
ls
sudo su
