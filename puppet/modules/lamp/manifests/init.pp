class lamp {

  # Install necessary packages
  package { ['apache2','php','php-mysql','mariadb-server','unzip']:
    ensure => installed,
  }

  service { 'apache2':
    ensure => running,
    enable => true,
    require => Package['apache2'],
  }

  service { 'mysql':
    ensure => running,
    enable => true,
    require => Package['mariadb-server'],
  }

  # Deploy PHP files
  file { '/var/www/html/index.php':
    ensure  => file,
    source  => 'puppet:///modules/lamp/index.php',
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0644',
    require => Service['apache2'],
  }

  file { '/var/www/html/add.php':
    ensure  => file,
    source  => 'puppet:///modules/lamp/add.php',
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0644',
    require => Service['apache2'],
  }

  file { '/var/www/html/view.php':
    ensure  => file,
    source  => 'puppet:///modules/lamp/view.php',
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0644',
    require => Service['apache2'],
  }

  # DB initialization file
  file { '/tmp/db_init.sql':
    ensure => file,
    source => 'puppet:///modules/lamp/db_init.sql',
    mode   => '0644',
  }

  exec { 'mysql-init':
    command => "/usr/bin/mysql < /tmp/db_init.sql || true",
    path    => ['/bin','/usr/bin'],
    onlyif  => "/usr/bin/test -f /tmp/db_init.sql",
    require => Service['mysql'],
  }
}

