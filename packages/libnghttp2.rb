require 'buildsystems/cmake'

class Libnghttp2 < CMake
  description 'library implementing HTTP/2 protocol'
  homepage 'https://nghttp2.org/'
  version "1.72.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/nghttp2/nghttp2.git'
  git_hashtag "v#{version.split('-').first}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cfb4f20eb7705a68b06b92776286b7e5a936a2626d5500d11779f49d2f80ca77',
     armv7l: 'cfb4f20eb7705a68b06b92776286b7e5a936a2626d5500d11779f49d2f80ca77',
       i686: '470296d8419651376bce5c07a55072848e441a3a14ccdc2221028f7fa389cb7f',
     x86_64: '16032d0a719c7cee0aa50a4508f56233c2756b0e39ec3dbe7fe316b3294aa8dd'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'jansson' => :build
  depends_on 'jemalloc' => :build
  depends_on 'libev' => :build
  depends_on 'py3_cython' => :build
  depends_on 'python3' => :build

  cmake_options '-DENABLE_SHARED_LIB=ON \
      -DENABLE_LIB_ONLY=ON'
end
