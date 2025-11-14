#!/bin/bash
apt-get update -y
apt-get install -y git wget curl gnupg
cd /opt
if [ ! -d "/opt/lamp-blog" ]; then
  git clone https://github.com/neeraj0654/lamp-blog-automation.git lamp-blog
fi
cd /opt/lamp-blog/puppet
wget https://apt.puppet.com/puppet7-release-focal.deb -O /tmp/puppet7.deb
dpkg -i /tmp/puppet7.deb || apt-get -f install -y
apt-get update -y
apt-get install -y puppet-agent
export PATH=$PATH:/opt/puppetlabs/bin
puppet apply manifests/site.pp --modulepath=modules || true

