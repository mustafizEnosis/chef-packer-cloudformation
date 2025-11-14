# policyfile.rb

# 1. Policy name changed to reflect the new target
name 'my_nginx_ubuntu'

# Where to find source cookbooks
default_source :supermarket

cookbook 'os-hardening', '~> 4.2.0'

# 2. Add your 'my_nginx' cookbook, assuming it's in the same directory
cookbook 'my_nginx', path: '.'

# 3. Updated run-list to include your nginx recipe
run_list 'my_nginx::default', 'os-hardening::default'

#
# ---------------------------------------------
# COMPLIANCE SCAN SETTINGS (MODIFIED)
# ---------------------------------------------
#
# Invoke the Compliance Phase
default['os-hardening']['compliance_phase'] = true

default['os-hardening']['reporter'] = 'chef-server-automate'

# 4. Set profile locations - Changed to a standard Linux baseline
#    and fetching it from GitHub instead of a local path.
#default['audit']['profiles']['dev-sec/linux-baseline'] = {
#  'git': 'https://github.com/dev-sec/linux-baseline'
#}
