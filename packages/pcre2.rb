require 'buildsystems/cmake'

class Pcre2 < CMake
  description 'The PCRE2 package contains a new generation of the Perl Compatible Regular Expression libraries.'
  homepage 'http://pcre.org/'
  version '10.50'
  license 'BSD-3'
  compatibility 'all'
  source_url 'https://github.com/PCRE2Project/pcre2.git'
  git_hashtag "pcre2-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1269b4a9303a12c546f92e020c497d87888fbb1755b746d90aa55416c1b0d255',
     armv7l: '1269b4a9303a12c546f92e020c497d87888fbb1755b746d90aa55416c1b0d255',
       i686: 'bab9e551cca0f35c908d0cc9456a83c6ce06b660bf5e031524201656ffad7ad7',
     x86_64: '2e7344f4d4d8adc92eb5839f050ee5d55e4474be9edd61e0ac7fb8dcf8ed1dce'
  })

  depends_on 'bzip2' => :executable
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'zlib' => :executable

  cmake_options '-DPCRE2_BUILD_TESTS=OFF \
      -DBUILD_SHARED_LIBS=ON \
      -DPCRE2_SUPPORT_JIT=ON \
      -DPCRE2_STATIC_PIC=ON \
      -DPCRE2_BUILD_PCRE2_16=ON \
      -DPCRE2_BUILD_PCRE2_32=ON'
end
