class nagios {

  package { ['nagios3','nagios-nrpe-plugin','apache2','php']:
    ensure => installed,
  }

  service { 'nagios3':
    ensure => running,
    enable => true,
    require => Package['nagios3'],
  }

  service { 'apache2':
    ensure => running,
    enable => true,
    require => Package['apache2'],
  }

  # Nagios config for monitoring the web server
  file { '/etc/nagios3/conf.d/lamp_web.cfg':
    ensure  => file,
    content => template('nagios/lamp_web.cfg.erb'),
    notify  => Service['nagios3'],
  }
}

