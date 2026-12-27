require 'buildsystems/autotools'

class Isl < Autotools
  description 'Integer Set Library for manipulating sets and relations of integer points bounded by linear constraints'
  homepage 'https://libisl.sourceforge.io/'
  version '0.28.1'
  license 'LGPL-2.1'
  compatibility 'all'
  source_url "https://libisl.sourceforge.io/isl-#{version}.tar.xz"
  source_sha256 'e8cd19c1647f98eeb331542b057507e6ed7159288ae0012781d7a481992a16ff'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c679058b5aa1e7b0e1b87a6481a1e32787fd86c8140aaf27719b378835d3d57d',
     armv7l: 'c679058b5aa1e7b0e1b87a6481a1e32787fd86c8140aaf27719b378835d3d57d',
       i686: '49a65a5fd317cece66905425b3f379e7ffc421b61fcf8dffb13169521908fab4',
     x86_64: 'dccb834ee220ba96f34112959260d78760c223a631d4ce2234170ce885c54804'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gmp' => :library
end
