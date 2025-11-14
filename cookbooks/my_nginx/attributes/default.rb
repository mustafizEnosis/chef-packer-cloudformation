# The domain name for your site
default['my_nginx']['server_name'] = 'chef.example.com'

# The directory where your website files will live
default['my_nginx']['doc_root'] = '/var/www/my_site'

# The user/group Nginx runs as (Debian/Ubuntu)
default['my_nginx']['user'] = 'www-data'
default['my_nginx']['group'] = 'www-data'
