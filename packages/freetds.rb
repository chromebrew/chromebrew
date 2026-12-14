require 'buildsystems/autotools'

class Freetds < Autotools
  description 'FreeTDS is a set of libraries for Unix and Linux that allows your programs to natively talk to Microsoft SQL Server and Sybase databases.'
  homepage 'https://www.freetds.org/'
  version '1.6.4'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/FreeTDS/freetds.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7c67fa7b79c2208f268df0e294d72d3f5d29a9071849f871d0aebfe436b33c2c',
     armv7l: '7c67fa7b79c2208f268df0e294d72d3f5d29a9071849f871d0aebfe436b33c2c',
       i686: '1c1168d1c4cd305f8d62edd3ce852364d7381b2cc8356307ca027b9e425aee26',
     x86_64: '790838a1eaf007cb6e5b0dac84774a5fc8bfe10b9d51960124b973478c9f8e90'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gperf' => :build
  depends_on 'libtool' => :executable
  depends_on 'ncurses' => :executable
  depends_on 'openssl' => :library
  depends_on 'readline' => :executable
  depends_on 'unixodbc' => :library

  def self.prebuild
    system 'autoreconf -fiv'
  end

  def self.postinstall
    ExitMessage.add <<~EOM
      Edit the #{CREW_PREFIX}/etc/freetds.conf file to add servers.

      Test the connection with #{CREW_PREFIX}/bin/tsql.
    EOM
  end
end
