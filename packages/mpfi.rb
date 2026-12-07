require 'buildsystems/autotools'

class Mpfi < Autotools
  description 'C library for interval arithmetic'
  homepage 'http://perso.ens-lyon.fr/nathalie.revol/software.html'
  version '1.5.5'
  license 'GPL'
  compatibility 'all'
  source_url 'https://gitlab.inria.fr/mpfi/mpfi.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c5d63ef7f7f0beba780a91ede3bcfa9dc3d7020adf0ad5e049e5b653d81bdbee',
     armv7l: 'c5d63ef7f7f0beba780a91ede3bcfa9dc3d7020adf0ad5e049e5b653d81bdbee',
       i686: 'ab66b4ca606744afecc82c319e8dc76cbee10e6254ae82781e39f58f1b2274de',
     x86_64: 'cec8f114218114900cc2ddf90a3395d3b4e43c8f412ef3f3c6a11f7ca8b5690d'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gmp' => :library
  depends_on 'gnulib_git' => :build
  depends_on 'mpfr' => :library

  def self.patch
    patches = [
      ['https://salsa.debian.org/science-team/mpfi/-/raw/master/debian/patches/upstream-fix-tests-gcc14-technical_typo.patch?ref_type=heads&inline=false', 'fb6ba28419965b11088f71f25678bd0c83269413e2b7585ddccd4bf23c595d28'],
      ['https://salsa.debian.org/science-team/mpfi/-/raw/master/debian/patches/upstream-source-cleanup.patch?ref_type=heads&inline=false', 'c593847473294db704e942ddebcbc256a5b7e9caf4ac449f5db6a7a6901c5e31'],
      ['https://salsa.debian.org/science-team/mpfi/-/raw/master/debian/patches/upstream-tests-set_ld-not64bits-SKIP.patch?ref_type=heads&inline=false', 'f36fb51c45f91756b793102c00d24f3e030e9f9ecd8042c88c83ada28b86af14'],
      ['https://salsa.debian.org/science-team/mpfi/-/raw/master/debian/patches/upstream-autotools-refresh.patch?ref_type=heads&inline=false', '7710936284bce2ed669690d75f811bbdd85936175490aa6105902324ce46de0c'],
      ['https://salsa.debian.org/science-team/mpfi/-/raw/master/debian/patches/upstream-libtoolization-version_script.patch?ref_type=heads&inline=false', 'fe16c1d76e9465368ebd39650993a6aebac1c3f4e2f20ada5ee1c9d7d58d31f2']
    ]
    ConvenienceFunctions.patch(patches) if version.eql?('1.5.4')
  end
end
