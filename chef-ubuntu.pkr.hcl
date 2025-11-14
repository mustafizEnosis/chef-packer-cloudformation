packer {
    required_plugins {
        amazon = {
            version = ">= 1.2.1"
            source = "github.com/hashicorp/amazon"
        }
    }
}

//builder
source "amazon-ebs" "ubuntu" {
    #access_key = "ACCESS_KEY" //Better way exists
    #secret_key = "SECRET_KEY" //Better way exists
    ami_name = "my-first-packer-ami"
    instance_type = "t2.micro"
    region = "us-east-1"
    source_ami = "ami-0360c520857e3138f"
    ssh_username = "ubuntu"

    # 1. Tell AWS to use this existing key pair
    ssh_keypair_name = "packer-debug-key"
    
    # 2. Tell Packer where to find YOUR COPY of the private key
    ssh_private_key_file = "./packer-debug-key.pem"
}

build {
    name = "my-first-ubuntu"
    sources = ["source.amazon-ebs.ubuntu"]

    provisioner "file" {
        source      = "cookbooks"
        destination = "/tmp"
    }

    provisioner "shell" {
        inline = [
        "echo 'Creating Chef config files...'",

        # 1. Create a solo.rb config file
        "sudo mkdir -p /etc/chef",
        "echo 'cookbook_path \"/tmp/cookbooks\"' | sudo tee /etc/chef/solo.rb",

        # 2. Create a node.json file with your run_list
        "echo '{\"run_list\": [\"recipe[my_nginx::default]\"]}' | sudo tee /etc/chef/node.json",

        # 3. Install Chef Infra Client
        "echo 'Installing Chef...'",
        "curl -L https://chef.io/chef/install.sh | sudo bash",

        # 4. Run chef-solo
        "echo 'Running chef-solo...'",
        "sudo CHEF_LICENSE='accept' chef-solo -c /etc/chef/solo.rb -j /etc/chef/node.json"
        ]
    }

    post-processor "vagrant" {}
    post-processor "compress" {}
}