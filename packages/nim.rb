require 'package'

class Nim < Package
  description 'Nim is a statically typed compiled systems programming language.'
  homepage 'https://nim-lang.org/'
  version '2.4.4'
  license 'MIT'
  compatibility 'all'
  source_url "https://nim-lang.org/download/nim-#{version}.tar.xz"
  source_sha256 'cbca6a1e440c2b76bd79ba0de4930c7095431609f916c99835a96eb9d67418f0'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '98b0d40e72490c18187871dc5210e952066c5845bfa60d9b79b6074194b0de86',
     armv7l: '98b0d40e72490c18187871dc5210e952066c5845bfa60d9b79b6074194b0de86',
       i686: 'fad7700beca9392eadc519859371066f792b3220b5ed02eaae63053ba2911be2',
     x86_64: '096859e3ac87b8617cc9c902fdcc39ecc1e46caae992730a1eddf3f45635f2e8'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'pcre' => :executable

  def self.patch
    system 'sed -i "s,^ucpu=.*,ucpu=\"arm\"," build.sh' if ARCH == 'aarch64'
    system "sed -i \"s,/usr/local,#{CREW_DEST_PREFIX},g\" install.sh"
  end

  def self.build
    if ARCH == 'i686'
      # Fix fatal error: nimbase.h: No such file or directory.
      system 'CFLAGS+=" -I$(pwd)/lib" ./build.sh'
    else
      system './build.sh'
    end
    system 'bin/nim c koch'
    system './koch boot -d:release'
    if ARCH == 'i686'
      # Fix SYS_getrandom undeclared. See https://github.com/nim-lang/Nim/issues/19052.
      system './koch tools -d:nimNoGetRandom'
    else
      system './koch tools'
    end
  end

  def self.install
    system "./install.sh #{CREW_DEST_PREFIX}/share"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.ln_s "#{CREW_PREFIX}/share/nim/bin/nim", "#{CREW_DEST_PREFIX}/bin/nim"
  end
end
