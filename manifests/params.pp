# Class: timezone::params
#
# Defines all the variables used in the module.
#
class timezone::params {
  case $facts['os']['family'] {
    'Debian': {
      $package = 'tzdata'
      $zoneinfo_dir = '/usr/share/zoneinfo/'
      $localtime_file = '/etc/localtime'
      $timezone_file = '/etc/timezone'
      $timezone_file_template = 'timezone/timezone.erb'
      $timezone_update = 'dpkg-reconfigure -f noninteractive tzdata'
    }
    'RedHat', 'Linux': {
      $package = 'tzdata'
      $zoneinfo_dir = '/usr/share/zoneinfo/'
      $localtime_file = '/etc/localtime'
      case $facts['os']['release']['major'] {
        '7': {
          $timezone_file = false
        }
        default: {
          $timezone_file = '/etc/sysconfig/clock'
        }
      }
      $timezone_file_template = 'timezone/clock.erb'
      $timezone_update = false
    }
    'Gentoo': {
      $package = 'sys-libs/timezone-data'
      $zoneinfo_dir = '/usr/share/zoneinfo/'
      $localtime_file = '/etc/localtime'
      $timezone_file = '/etc/timezone'
      $timezone_file_template = 'timezone/timezone.erb'
      $timezone_update = 'emerge --config timezone-data'
    }
    'Archlinux': {
      $package = 'tzdata'
      $zoneinfo_dir = '/usr/share/zoneinfo/'
      $localtime_file = '/etc/localtime'
      $timezone_file = false
      $timezone_update = 'timedatectl set-timezone '
    }
    'Suse': {
      $package = 'timezone'
      $zoneinfo_dir = '/usr/share/zoneinfo/'
      $localtime_file = '/etc/localtime'
      $timezone_file = false
      $timezone_update = 'zic -l '
    }
    'FreeBSD': {
      $package      = undef
      $zoneinfo_dir = '/usr/share/zoneinfo/'
      $localtime_file = '/etc/localtime'
      $timezone_file = false
    }
    default: {
      case $facts['os']['name'] {
        default: {
          fail("Unsupported platform: ${facts['os']['family']}/${facts['os']['name']}")
        }
      }
    }
  }
}
