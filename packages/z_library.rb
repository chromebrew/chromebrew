require 'package'

class Z_library < Package
  description 'Z-Library launcher for desktop'
  homepage 'https://z-library.biz/'
  version '3.3.2'
  license 'Apache-2.0, BSD, MIT, others'
  compatibility 'aarch64 armv7l x86_64'
  min_glibc '2.29'
  source_url "https://s3proxy-alp.cdn-zlib.sk/swfs_second_public_files/soft/desktop/Z-Library-#{version}.tar.gz"
  source_sha256 '8ecb68373b96e921db95c2d2a088b2d59f051a7f31bc28c93f7eb2135a980cd9'

  depends_on 'gtk3' => :logical

  no_compile_needed

  def self.build
    File.write 'z-library.sh', <<~EOF
      #!/bin/bash
      export LD_LIBRARY_PATH=#{CREW_PREFIX}/share/z-library:$LD_LIBRARY_PATH
      cd #{CREW_PREFIX}/share/z-library
      ./Z-Library --no-sandbox "$@"
    EOF
  end

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/z-library"
    FileUtils.install 'z-library.sh', "#{CREW_DEST_PREFIX}/bin/z-library", mode: 0o755
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/z-library"
  end

  def self.postinstall
    ExitMessage.add "\nType 'z-library' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{CREW_PREFIX}/.config/Z-Library")
  end
end
