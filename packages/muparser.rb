require 'buildsystems/cmake'

class Muparser < CMake
  description 'muParser is an extensible high performance math expression parser library written in C++.'
  homepage 'https://beltoforion.de/article.php?a=muparser'
  version '2.4.0'
  license 'BSD-2'
  compatibility 'all'
  source_url 'https://github.com/beltoforion/muparser.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '27f17e4bc512e02e45e02cf1aae79bba05ac6313a130014548925e18438d21c6',
     armv7l: '27f17e4bc512e02e45e02cf1aae79bba05ac6313a130014548925e18438d21c6',
       i686: '1c1a54953e7dad4a4afa8bad16ad08ac0bab2a38362470582b48ef83320d2179',
     x86_64: '066ae7617dbf73a29c8ad7037828fcc0322f43d374687a3e814430d058fa803f'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openmp' => :library

  cmake_options '-DENABLE_WIDE_CHAR=ON -DENABLE_SAMPLES=OFF'
end
