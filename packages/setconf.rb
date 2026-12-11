# Adapted from Arch Linux setconf PKGBUILD at:
# https://github.com/archlinux/svntogit-community/raw/packages/setconf/trunk/PKGBUILD

require 'package'

class Setconf < Package
  description 'Utility for easily changing settings in configuration files'
  homepage 'https://setconf.roboticoverlords.org/'
  version '0.7.8'
  compatibility 'all'
  license 'GPL2'
  source_url "https://setconf.roboticoverlords.org/setconf-#{version}.tar.xz"
  source_sha256 '858bdf8fc1d351c2e5c95bc629a6fbc9ef5f89ac906f3f31e7117299e57917be'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c57aa699ac9eaf4dca0fa0a89449c2993287039cfef8561294844312eabb1cb8',
     armv7l: 'c57aa699ac9eaf4dca0fa0a89449c2993287039cfef8561294844312eabb1cb8',
       i686: '0542be183fbb1dac2364d501dc4a5ba097e6a34bba27a8f9258702bfb549516e',
     x86_64: '7d2e6cd0170d2b4f4cb08170d09dae82e96e519a7b119fa24a3218183e012f8a'
  })

  depends_on 'gzip' => :build
  depends_on 'python3' => :logical

  def self.install
    system 'gunzip setconf.1.gz'
    FileUtils.install 'setconf.py', "#{CREW_DEST_PREFIX}/bin/setconf", mode: 0o755
    FileUtils.install 'setconf.1', "#{CREW_DEST_MAN_PREFIX}/man1/setconf.1", mode: 0o644
  end
end
