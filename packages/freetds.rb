require 'buildsystems/autotools'

class Freetds < Autotools
  description 'FreeTDS is a set of libraries for Unix and Linux that allows your programs to natively talk to Microsoft SQL Server and Sybase databases.'
  homepage 'https://www.freetds.org/'
  version '1.6.3'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/FreeTDS/freetds.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'dbc0aebcc5a7265f89232adb1eddad8e425404bcf8c1621d88d43ca73a79cfc3',
     armv7l: 'dbc0aebcc5a7265f89232adb1eddad8e425404bcf8c1621d88d43ca73a79cfc3',
       i686: '2313b43481b88f9b2a046694846ddb92fbed5ad54687fb0aa0f857f44b3266dc',
     x86_64: 'dd44e0c53711b7c3e8b83f98d110ca84a670986e766660f901a0013bc7a87e96'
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
