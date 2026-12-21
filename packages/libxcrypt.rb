require 'buildsystems/autotools'

class Libxcrypt < Autotools
  description 'Modern library for one-way hashing of passwords'
  homepage 'https://github.com/besser82/libxcrypt/'
  version '4.5.2'
  license 'LGPL-2.1+, public-domain, BSD and BSD-2'
  compatibility 'all'
  source_url 'https://github.com/besser82/libxcrypt.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b9a0db5021bcdbd7370d3eb2f073bcad3a210431ec14b8ab420ab5d1e2ecd894',
     armv7l: 'b9a0db5021bcdbd7370d3eb2f073bcad3a210431ec14b8ab420ab5d1e2ecd894',
       i686: 'c7302edd5860d24ae465cc1c8630191e4dd3e718b14a8b16925f2251b876fe9c',
     x86_64: '67f9ad390f2891a31ca957029ad8c3c65eefe79ce231a9c5038a9aed2cd60688'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'llvm_dev' => :build

  conflicts_ok

  # ENV['CREW_LINKER'] = 'lld'
  # run_tests
end
