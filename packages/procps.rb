require 'buildsystems/autotools'

class Procps < Autotools
  description 'procps is a set of command line and full-screen utilities that provide information out of the pseudo-filesystem most commonly located at /proc.'
  homepage 'https://gitlab.com/procps-ng/procps'
  version '4.0.8'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://gitlab.com/procps-ng/procps.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '22fd5323d52941d394eebbbc80dd4ab3a590b7b68c933133e2cb10d6416a092e',
     armv7l: '22fd5323d52941d394eebbbc80dd4ab3a590b7b68c933133e2cb10d6416a092e',
       i686: '2db3bf2204428d40cc5914fd2a1d3cf0d797eb47274a3bbdfdfb1b19821f363d',
     x86_64: '265c33efc865957466a9ad0dd547909f31beec8c450b35f43ba748a7110c8581'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ncurses' => :executable

  conflicts_ok # Conflicts with uutils_coreutils.

  def self.patch
    patches = [
      # Fix compatibility with older glibc.
      ['https://gitlab.com/procps-ng/procps/-/commit/c0caea27796315d4628a0f60e24ff572add9ed07.diff', '24b6928e87f388f633b51b98025c15ca6cd40c4cd388278cbb98bd06c64be719']
    ]
    ConvenienceFunctions.patch(patches) if version == '4.0.7'
  end

  autotools_configure_options ('--disable-pidwait' if ARCH == 'i686').to_s
end
