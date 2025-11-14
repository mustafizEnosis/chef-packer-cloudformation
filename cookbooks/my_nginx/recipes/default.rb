#
# Cookbook:: my_nginx
# Recipe:: default
#
# Copyright:: 2025, The Authors, All Rights Reserved.

apt_update 'Update package cache' do
  action :update
end

# 1. Install the Nginx package
package 'nginx-full' do
  action :install
end

# 2. Define the Nginx service
# We define this first so other resources can notify it to reload.
service 'nginx' do
  supports status: true, restart: true, reload: true
  action [:enable, :start]
end

# 4. Create a test index.html page
file '/var/www/html/index.html' do
  content "<h1>Hello! This Nginx site is managed by Chef client!</h1>
           <h2>Served from host: ##HOSTNAME##</h2>"
  owner node['my_nginx']['user']
  group node['my_nginx']['group']
  mode '0644'
  action :create
end

# 2. Create the Nginx config to do the replacement
file '/etc/nginx/sites-available/default' do
  content <<-EOF
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    
    root /var/www/html;
    index index.html;
    server_name _;

    location / {
        # Tells Nginx to replace the string '##HOSTNAME##'
        # with the value of the $hostname variable.
        sub_filter '##HOSTNAME##' '$hostname';
        
        # Only run the filter once (more efficient)
        sub_filter_once on;
    }
}
  EOF
  mode '0644'
  notifies :restart, 'service[nginx]', :delayed
end
