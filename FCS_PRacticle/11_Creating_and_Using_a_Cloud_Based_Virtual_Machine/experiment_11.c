/* Experiment 11: Creating and Configuring a Cloud-Based Virtual Machine */
#include <stdio.h>

int main()
{
    int a = 25, b = 17;
    printf("Sum of %d and %d = %d\n", a, b, a + b);
    return 0;
}

/*
--- Cloud VM Creation, SSH, Setup & Cleanup Commands ---
gcloud compute instances create focs-vm --zone=asia-south1-a --machine-type=e2-micro \
  --image-family=ubuntu-2204-lts --image-project=ubuntu-os-cloud --boot-disk-size=10GB --tags=http-server
gcloud compute instances list
gcloud compute ssh focs-vm --zone=asia-south1-a

# Inside VM:
whoami && hostname
cat /etc/os-release | head -n 4
uname -r && nproc && free -h && df -h /
mkdir cloud_lab && cd cloud_lab
echo "Running on a cloud VM" > hello.txt
cp hello.txt copy.txt
sudo apt update && sudo apt install -y build-essential nginx
gcc sum.c -o sum && ./sum
systemctl status nginx --no-pager | head -n 4
curl -s localhost | head -n 4

# Stop & Delete VM:
gcloud compute instances stop focs-vm --zone=asia-south1-a
gcloud compute instances delete focs-vm --zone=asia-south1-a --quiet
gcloud compute instances list
*/
