require 'buildsystems/autotools'

class Freetds < Autotools
  description 'FreeTDS is a set of libraries for Unix and Linux that allows your programs to natively talk to Microsoft SQL Server and Sybase databases.'
  homepage 'https://www.freetds.org/'
  version '1.6.6'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/FreeTDS/freetds.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'fcfb42b0a82ab5f8768fc7b76b41e5ff608cfbfec91875e8c3418deec7088deb',
     armv7l: 'fcfb42b0a82ab5f8768fc7b76b41e5ff608cfbfec91875e8c3418deec7088deb',
       i686: '6a6770fa53bfc1763024790ce78eb1097e5a67bd08161b4deae5d3833045b113',
     x86_64: '3ad7b3301e0205ae1726f6aabdf9b6faee7e675bbfb05eaa53ab5398da2b2a08'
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
