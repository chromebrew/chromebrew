require 'buildsystems/cmake'

class Pivy < CMake
  description 'python bindings to coin3d'
  homepage 'https://github.com/coin3d/pivy'
  version '0.6.12'
  license 'ISC'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/coin3d/pivy.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '059df12ee1e55a8774a9899f3feafc6e4bd8816229416828d222821087ddad3d',
     armv7l: '059df12ee1e55a8774a9899f3feafc6e4bd8816229416828d222821087ddad3d',
     x86_64: '43aac5de4d13c8c9b84b001c65175e2d7014921f9a9c15c2ebce51e8f6edd57b'
  })

  depends_on 'coin' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'swig' => :library
end
