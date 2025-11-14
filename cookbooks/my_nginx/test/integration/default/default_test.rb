# InSpec test for recipe webserver_test::default

# The InSpec reference, with examples and extensive documentation, can be
# found at https://www.inspec.io/docs/reference/resources/

describe package('nginx-full') do
  it { should be_installed }
end

describe service('nginx') do
  # it { should be_enabled } https://github.com/chef/chef/issues/7119
  it { should be_running }
end

describe command('curl localhost') do
  its('stdout') { should match /Hello/ }
end

describe port(80) do
  it { should be_listening }
end