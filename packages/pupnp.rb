require 'buildsystems/cmake'

class Pupnp < CMake
  description 'PUPnP is the Portable SDK for UPnP devices.'
  homepage 'https://pupnp.github.io/pupnp/'
  version '22.4.0'
  compatibility 'all'
  license 'BSD-3'
  source_url 'https://github.com/pupnp/pupnp.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'dcd3c6f4d796a8066187d4bdd73d3e2077db753441aff0bb77678ace47920230',
     armv7l: 'dcd3c6f4d796a8066187d4bdd73d3e2077db753441aff0bb77678ace47920230',
       i686: 'aac7dd5eb4327d02ec3a3c037437d5ac8c8bbb815cb3a08123c2a14c5e1a0623',
     x86_64: 'e0c30ef109573f0311f2632b2d71af30553d47d0c17b71a65c4d8c11555a5772'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gtest' => :build

  cmake_options "-DUPNP_ENABLE_TESTING=OFF -DGTest_DIR=#{CREW_LIB_PREFIX}/cmake/GTest"

  # Building tests fails.
  # Test failures on armv7l:
  # 50 - test-upnp-threadpool-overflow (Failed)
  # 51 - test-upnp-threadpool-overflow-static (Failed)
  # run_tests unless ARCH == 'armv7l'
end
